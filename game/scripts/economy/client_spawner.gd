extends Node2D
## Customer spawner and orders (docs/design/SYSTEM_ECONOMY_MARKET.md §3).
## - Keeps the active customers per zone at the band targets of §3.3 (Morning 6, Afternoon 8, Evening 10,
##   Night 10), never above the global cap of 12. Customers spawn at sidewalk drop-off points, preferably
##   more than one screen away from the player.
## - A new order arrives every 30–45 s: band timer (45/40/30/35 s) ±25% jitter, clamped to 30–45 s.
##   At most 3 open orders. Zone → archetype → product (only unlocked products; fallback Dock Weed) → qty.
## - The price is fixed at creation: unit = Market.unit_price(product, zone), offer = qty × unit × A (to 5 WKC).
## - Orders are announced with a phone-style toast (GameState.push_notification).
## All numbers come from res://data/market.json ("customers", "zones").
## SAVE: group "saveable", save_key "client_orders" (active orders and the next order time, absolute game time).

const EconomyData := preload("res://scripts/economy/economy_data.gd")
const ProductDB := preload("res://scripts/data/product_db.gd")
const ClientScript := preload("res://scripts/economy/client.gd")
const TILE := 32
const WALKABLE_TILES := [2, 6, 7, 8] # docas_velhas.gd T.SIDEWALK, T.YARD, T.PLAZA, T.PIER

signal order_created(order: Dictionary)

@export var map_path: NodePath = NodePath("../DocasVelhas")
@export var enabled: bool = true

var save_key := "client_orders"
var interval_log: Array[float] = []
var _next_order_at: float = 0.0
var _next_id: int = 1
var _refill_accum: float = 0.0
var _rng := RandomNumberGenerator.new()


func _ready() -> void:
	add_to_group("saveable")
	_rng.randomize()
	_next_order_at = DayClock.now() + float(_cfg().get("first_order_delay_s", 12.0))


func _cfg() -> Dictionary:
	return EconomyData.customers_config()


func cap() -> int:
	return int(_cfg().get("cap", 12))


func max_open_orders() -> int:
	return int(_cfg().get("max_open_orders", 3))


func clients() -> Array[Node]:
	var out: Array[Node] = []
	for c in get_children():
		if c.is_in_group("clients") and not bool(c.get("leaving")) and not c.is_queued_for_deletion():
			out.append(c)
	return out


func active_count() -> int:
	return clients().size()


func open_orders() -> int:
	var n := 0
	for c in clients():
		if bool(c.call("has_order")):
			n += 1
	return n


func count_in_zone(zone_id: String) -> int:
	var n := 0
	for c in clients():
		if str(c.get("zone_id")) == zone_id:
			n += 1
	return n


## Seconds until the next order: band timer ± jitter, clamped to [min, max] (30–45 s).
func next_interval(band: String) -> float:
	var table := EconomyData.section(_cfg(), "order_interval_s")
	var base := float(table.get(band, 40.0))
	var jitter := float(_cfg().get("order_interval_jitter", 0.25))
	var t := base * _rng.randf_range(1.0 - jitter, 1.0 + jitter)
	t = clampf(t, float(_cfg().get("order_interval_min_s", 30.0)), float(_cfg().get("order_interval_max_s", 45.0)))
	interval_log.append(t)
	if interval_log.size() > 256:
		interval_log.remove_at(0)
	return t


func seconds_to_next_order() -> float:
	return maxf(_next_order_at - DayClock.now(), 0.0)


func _process(delta: float) -> void:
	if not enabled:
		return
	_refill_accum += delta
	if _refill_accum >= 1.0:
		_refill_accum = 0.0
		refill_population()
	if DayClock.now() >= _next_order_at:
		create_order()
		_next_order_at = DayClock.now() + next_interval(DayClock.band())


# --- Population -----------------------------------------------------------

func zone_target(zone_id: String, band_index: int) -> int:
	var row: Variant = EconomyData.section(_cfg(), "zone_targets").get(zone_id, [])
	if row is Array and band_index >= 0 and band_index < (row as Array).size():
		return int((row as Array)[band_index])
	return 0


## Spawns idle customers up to the band target of each zone (cap 12) and sends extra idle ones away.
func refill_population() -> void:
	var band_index := DayClock.band_index()
	for zone_id: String in Market.zone_ids():
		var target := zone_target(zone_id, band_index)
		while count_in_zone(zone_id) < target and active_count() < cap():
			if spawn_client(zone_id) == null:
				break
		var extra := count_in_zone(zone_id) - target
		if extra > 0:
			for c in clients():
				if extra <= 0:
					break
				if str(c.get("zone_id")) == zone_id and not bool(c.call("has_order")) and not _visible_to_player((c as Node2D).global_position):
					c.call("leave")
					extra -= 1


func spawn_client(zone_id: String, at: Variant = null) -> Node2D:
	if active_count() >= cap():
		return null
	var c: Node2D = ClientScript.new()
	c.set("client_id", _next_id)
	_next_id += 1
	c.set("zone_id", zone_id)
	c.set("leave_time", float(_cfg().get("leave_time_s", 2.5)))
	c.position = at if at is Vector2 else pick_spawn_point(zone_id)
	c.name = "Client%d" % int(c.get("client_id"))
	add_child(c)
	return c


func _player() -> Node2D:
	return get_tree().get_first_node_in_group("player") as Node2D


func _visible_to_player(pos: Vector2) -> bool:
	var player := _player()
	if player == null:
		return false
	return player.global_position.distance_to(pos) < float(_cfg().get("spawn_min_distance", 720.0))


func _map() -> Node:
	return get_node_or_null(map_path)


func _walkable(map: Node, tile: Vector2i) -> bool:
	return int(map.call("get_tile", tile.x, tile.y)) in WALKABLE_TILES


## Nearest walkable tile (sidewalk, yard, plaza, pier) to a drop-off tile.
func _snap_tile(tile: Vector2i) -> Vector2i:
	var map := _map()
	if map == null or not map.has_method("get_tile"):
		return tile
	if _walkable(map, tile):
		return tile
	for r in range(1, 5):
		for dy in range(-r, r + 1):
			for dx in range(-r, r + 1):
				var t := tile + Vector2i(dx, dy)
				if _walkable(map, t):
					return t
	return tile


func drop_off_points(zone_id: String) -> Array[Vector2]:
	var out: Array[Vector2] = []
	var drops: Variant = Market.zone_config(zone_id).get("drop_offs", [])
	if drops is Array:
		for d: Variant in drops:
			if d is Array and (d as Array).size() >= 2:
				var t := _snap_tile(Vector2i(int((d as Array)[0]), int((d as Array)[1])))
				out.append(Vector2(t * TILE) + Vector2(TILE, TILE) * 0.5)
	return out


## A drop-off point of the zone, out of the player's view if possible, with a small random offset.
func pick_spawn_point(zone_id: String) -> Vector2:
	var points := drop_off_points(zone_id)
	if points.is_empty():
		return global_position
	var hidden: Array[Vector2] = []
	for p in points:
		if not _visible_to_player(p):
			hidden.append(p)
	var pool := hidden if not hidden.is_empty() else points
	var p: Vector2 = pool[_rng.randi_range(0, pool.size() - 1)]
	return p + Vector2(_rng.randf_range(-8.0, 8.0), _rng.randf_range(-8.0, 8.0))


# --- Orders ---------------------------------------------------------------

func _weighted_pick(weights: Dictionary) -> String:
	var total := 0.0
	for k: String in weights.keys():
		total += maxf(float(weights[k]), 0.0)
	if total <= 0.0:
		return ""
	var roll := _rng.randf() * total
	for k: String in weights.keys():
		roll -= maxf(float(weights[k]), 0.0)
		if roll <= 0.0:
			return k
	return str(weights.keys()[weights.size() - 1])


func _pick_zone(band_index: int) -> String:
	var weights := {}
	for zone_id: String in Market.zone_ids():
		var t := zone_target(zone_id, band_index)
		if t > 0:
			weights[zone_id] = t
	var picked := _weighted_pick(weights)
	if picked == "" and not Market.zone_ids().is_empty():
		picked = Market.zone_ids()[0]
	return picked


func _archetypes() -> Dictionary:
	return EconomyData.section(_cfg(), "archetypes")


func _pick_archetype(zone_id: String, band: String) -> String:
	var valid := {}
	var weighted := {}
	for id: String in _archetypes().keys():
		var a: Dictionary = _archetypes()[id]
		if not bool(a.get("spawnable", true)):
			continue
		var bands: Array = a.get("bands", [])
		if not band in bands:
			continue
		var req := str(a.get("requires_product", ""))
		if req != "" and not ProductDB.is_enabled(req):
			continue
		valid[id] = 1.0
		var w := float(EconomyData.section(a, "zones").get(zone_id, 0.0))
		if w > 0.0:
			weighted[id] = w
	var picked := _weighted_pick(weighted)
	return picked if picked != "" else _weighted_pick(valid)


func _pick_product(archetype: String) -> String:
	var a := EconomyData.section(_archetypes(), archetype)
	var weights := {}
	var products := EconomyData.section(a, "products")
	for p: String in products.keys():
		if ProductDB.is_enabled(p):
			weights[p] = products[p]
	var picked := _weighted_pick(weights)
	return picked if picked != "" else "prod_erva"


func _pick_qty(archetype: String, product: String) -> int:
	var q := EconomyData.section(EconomyData.section(_archetypes(), archetype), "qty")
	var range_v: Variant = q.get(product, q.get("default", [1, 1]))
	if range_v is Array and (range_v as Array).size() >= 2:
		return _rng.randi_range(int((range_v as Array)[0]), int((range_v as Array)[1]))
	return 1


func _find_idle_client(zone_id: String) -> Node2D:
	var fallback: Node2D = null
	for c in clients():
		if str(c.get("zone_id")) != zone_id or bool(c.call("has_order")):
			continue
		if not _visible_to_player((c as Node2D).global_position):
			return c as Node2D
		fallback = c as Node2D
	return fallback


## Creates one order (returns {} when the open-order limit or the customer cap blocks it).
func create_order(zone_override: String = "") -> Dictionary:
	if open_orders() >= max_open_orders():
		return {}
	var band := DayClock.band()
	var zone_id := zone_override if zone_override != "" else _pick_zone(DayClock.band_index())
	var archetype := _pick_archetype(zone_id, band)
	if archetype == "":
		return {}
	var client := _find_idle_client(zone_id)
	if client == null:
		client = spawn_client(zone_id)
	if client == null:
		return {}
	var a := EconomyData.section(_archetypes(), archetype)
	var product := _pick_product(archetype)
	var qty := _pick_qty(archetype, product)
	var unit := Market.unit_price(product, zone_id)
	var offer := Market.offer_for(qty, unit, float(a.get("budget", 1.0)))
	var limit := float(a.get("time_limit_s", 120.0))
	var order := {
		"id": int(client.get("client_id")),
		"zone": zone_id,
		"archetype": archetype,
		"product": product,
		"qty": qty,
		"unit": unit,
		"offer": offer,
		"created_at": DayClock.now(),
		"expires_at": DayClock.now() + limit,
		"saturated": Market.is_saturated(zone_id, product),
	}
	client.call("set_order", order)
	var arrow := tr("PRICE_HINT_SATURATED") if bool(order["saturated"]) else ""
	GameState.push_notification(tr("NOTIF_ORDER_NEW") % [str(client.call("archetype_name")), qty, ProductDB.display_name(product),
		Market.zone_name(zone_id), GameState.format_money(offer) + arrow, ClientScript._mmss(limit)], "info")
	order_created.emit(order)
	return order


# --- Save hooks -----------------------------------------------------------

func get_save_state() -> Dictionary:
	var orders: Array = []
	for c in clients():
		if bool(c.call("has_order")):
			var o: Dictionary = (c.get("order") as Dictionary).duplicate()
			var pos := (c as Node2D).position
			o["position"] = [pos.x, pos.y]
			orders.append(o)
	return {"next_order_at": _next_order_at, "next_id": _next_id, "orders": orders}


func load_save_state(d: Dictionary) -> void:
	for c in get_children():
		if c.is_in_group("clients"):
			remove_child(c)
			c.queue_free()
	_next_order_at = float(d.get("next_order_at", DayClock.now() + 30.0))
	_next_id = maxi(int(d.get("next_id", _next_id)), 1)
	var orders: Variant = d.get("orders", [])
	if orders is Array:
		for o: Variant in orders:
			if not (o is Dictionary):
				continue
			var od: Dictionary = (o as Dictionary).duplicate()
			var pos: Variant = od.get("position", null)
			var at: Variant = null
			if pos is Array and (pos as Array).size() == 2:
				at = Vector2(float((pos as Array)[0]), float((pos as Array)[1]))
			od.erase("position")
			var c := spawn_client(str(od.get("zone", "")), at)
			if c == null:
				break
			c.set("archetype", str(od.get("archetype", "")))
			c.call("set_order", od)
