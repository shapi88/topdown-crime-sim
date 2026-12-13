extends Node
## Autoload "Market": dynamic dose prices per product and zone (docs/design/SYSTEM_ECONOMY_MARKET.md §2).
##   raw  = P_base[p] × D[p] × Z[z,p,band] × (1 − S[z,p]) × C[z] × E[p,z] × N
##   unit = clamp(round(raw), 0.5 × P_base, 1.6 × P_base)
##   offer = qty × unit × A[archetype], rounded to the nearest 5 WKC
## D: city-wide demand (daily random walk), Z: zone/band demand table, S: saturation (rises with sales, decays
## exponentially with τ = 6 in-game hours), C: rival competition, E: city-event modifiers, N: night bonus.
## All numbers come from res://data/market.json. The static compute_* functions are pure (unit-tested).
## Events (at most one per in-game day, rolled at 06:00): RE-01, RE-03, RE-05, RE-09, RE-25, RE-29 (§2.5).
## SAVE: group "saveable", save_key "market" (D, S per zone/product, reputations, active events).

const EconomyData := preload("res://scripts/economy/economy_data.gd")
const ProductDB := preload("res://scripts/data/product_db.gd")
const TILE := 32.0

signal price_changed(zone_id: String, product_id: String)
signal event_started(event_id: String)
signal event_ended(event_id: String)

var save_key := "market"
var demand: Dictionary = {} # product_id -> D
var saturation: Dictionary = {} # zone_id -> {product_id: S}
var reputation: Dictionary = {} # faction_id -> -100..100
var active_events: Array[Dictionary] = [] # [{"id": String, "ends_at": float}]
var _last_tick: float = 0.0
var _tick_accum: float = 0.0
var _rng := RandomNumberGenerator.new()


func _ready() -> void:
	add_to_group("saveable")
	_rng.randomize()
	reset()
	DayClock.day_started.connect(_on_day_started)


func reset() -> void:
	var cfg := _cfg()
	demand.clear()
	saturation.clear()
	for p: String in _products().keys():
		demand[p] = float(EconomyData.section(cfg, "demand").get("start", 1.0))
	for zone: Dictionary in _zones():
		var row := {}
		for p: String in _products().keys():
			row[p] = 0.0
		saturation[str(zone.get("id", ""))] = row
	reputation = EconomyData.section(cfg, "reputation_start").duplicate()
	active_events.clear()
	_last_tick = DayClock.now()


# --- Pure formula (unit-tested) -------------------------------------------

static func compute_unit_price(p_base: int, d: float, z: float, s: float, c: float, e: float, n: float, clamp_min: float = 0.5, clamp_max: float = 1.6) -> int:
	var raw := float(p_base) * d * z * (1.0 - s) * c * e * n
	return clampi(roundi(raw), roundi(clamp_min * p_base), roundi(clamp_max * p_base))


static func compute_offer(qty: int, unit: int, budget_factor: float, round_to: int = 5) -> int:
	var raw := float(qty * unit) * budget_factor
	if round_to <= 1:
		return roundi(raw)
	return roundi(raw / float(round_to)) * round_to


## C[z] = 1 − strength × R[z], with R[z] = clamp(base_rival + event_rival − rep ÷ divisor, 0, 1) (§2.4).
static func compute_competition(base_rival: float, event_rival: float, rep: float, divisor: float = 40.0, strength: float = 0.2, c_min: float = 0.75, c_max: float = 1.0) -> float:
	var r := clampf(base_rival + event_rival - rep / divisor, 0.0, 1.0)
	return clampf(1.0 - strength * r, c_min, c_max)


## S × exp(−Δh ÷ τ), Δh in in-game hours (§2.3).
static func compute_decay(s: float, delta_hours: float, tau_hours: float) -> float:
	if tau_hours <= 0.0:
		return 0.0
	return s * exp(-delta_hours / tau_hours)


# --- Data helpers ---------------------------------------------------------

func _cfg() -> Dictionary:
	return EconomyData.market()


func _products() -> Dictionary:
	return EconomyData.section(_cfg(), "products")


func _zones() -> Array:
	var z: Variant = _cfg().get("zones", [])
	return z if z is Array else []


func zone_config(zone_id: String) -> Dictionary:
	for zone: Dictionary in _zones():
		if str(zone.get("id", "")) == zone_id:
			return zone
	return {}


func zone_ids() -> Array[String]:
	var ids: Array[String] = []
	for zone: Dictionary in _zones():
		ids.append(str(zone.get("id", "")))
	return ids


func zone_name(zone_id: String) -> String:
	var key := str(zone_config(zone_id).get("name_key", ""))
	return tr(key) if key != "" else zone_id


## Zone at a world position (first matching tile rect; the last zone is the fallback).
func zone_at(pos: Vector2) -> String:
	var tile := Vector2i(floori(pos.x / TILE), floori(pos.y / TILE))
	var zones := _zones()
	for zone: Dictionary in zones:
		var r: Array = zone.get("rect", [0, 0, 0, 0])
		if Rect2i(int(r[0]), int(r[1]), int(r[2]), int(r[3])).has_point(tile):
			return str(zone.get("id", ""))
	return str((zones[zones.size() - 1] as Dictionary).get("id", "")) if not zones.is_empty() else ""


func base_price(product_id: String) -> int:
	var p := EconomyData.section(_products(), product_id)
	return int(p.get("p_base", ProductDB.sale_price(product_id, true)))


# --- Factors --------------------------------------------------------------

func factor_d(product_id: String) -> float:
	return float(demand.get(product_id, 1.0))


func factor_z(zone_id: String, product_id: String, band_index: int = -1) -> float:
	var b := band_index if band_index >= 0 else DayClock.band_index()
	var table: Variant = EconomyData.section(zone_config(zone_id), "demand").get(product_id, [])
	if table is Array and b >= 0 and b < (table as Array).size():
		return float((table as Array)[b])
	return 1.0


func factor_s(zone_id: String, product_id: String) -> float:
	var row: Variant = saturation.get(zone_id, {})
	return float((row as Dictionary).get(product_id, 0.0)) if row is Dictionary else 0.0


func event_rival(zone_id: String) -> float:
	var total := 0.0
	for ev: Dictionary in active_events:
		total += float(EconomyData.section(_event_config(str(ev.get("id", ""))), "rival_zones").get(zone_id, 0.0))
	return total


func factor_c(zone_id: String) -> float:
	var zone := zone_config(zone_id)
	var comp := EconomyData.section(_cfg(), "competition")
	var rival := str(zone.get("rival", ""))
	var base := float(zone.get("base_rival", 0.0))
	var rep := 0.0
	match rival:
		"rust_crew":
			rep = float(reputation.get("rust_crew", 0))
		"syndicate_if_negative":
			rep = 0.0
			if float(reputation.get("syndicate", 0)) >= 0.0:
				base = 0.0 # Dock Syndicate only competes while the player's reputation is negative
		_:
			base = 0.0
	if base <= 0.0 and event_rival(zone_id) <= 0.0:
		return 1.0
	return compute_competition(base, event_rival(zone_id), rep, float(comp.get("rep_divisor", 40.0)),
		float(comp.get("strength", 0.2)), float(comp.get("min", 0.75)), float(comp.get("max", 1.0)))


func factor_e(product_id: String, zone_id: String) -> float:
	var e := 1.0
	for ev: Dictionary in active_events:
		var cfg := _event_config(str(ev.get("id", "")))
		e *= float(cfg.get("price_all", 1.0))
		e *= float(EconomyData.section(cfg, "price_zones").get(zone_id, 1.0))
		e *= float(EconomyData.section(cfg, "price_products").get(product_id, 1.0))
	var clamp_arr: Array = _cfg().get("event_clamp", [0.7, 1.5])
	return clampf(e, float(clamp_arr[0]), float(clamp_arr[1]))


func factor_n() -> float:
	return float(_cfg().get("night_bonus", 1.2)) if GameState.is_night() else 1.0


## Current unit price of one dose of product_id in zone_id.
func unit_price(product_id: String, zone_id: String) -> int:
	var clamp_arr: Array = _cfg().get("price_clamp", [0.5, 1.6])
	return compute_unit_price(base_price(product_id), factor_d(product_id), factor_z(zone_id, product_id),
		factor_s(zone_id, product_id), factor_c(zone_id), factor_e(product_id, zone_id), factor_n(),
		float(clamp_arr[0]), float(clamp_arr[1]))


func offer_for(qty: int, unit: int, budget_factor: float) -> int:
	return compute_offer(qty, unit, budget_factor, int(_cfg().get("offer_round", 5)))


## True when the zone is saturated enough to show the down-arrow hint (S ≥ 0.25).
func is_saturated(zone_id: String, product_id: String) -> bool:
	var threshold := float(EconomyData.section(_cfg(), "saturation").get("hint_threshold", 0.25))
	return factor_s(zone_id, product_id) >= threshold


# --- Saturation -----------------------------------------------------------

## Each dose sold in a zone adds k[p] to S[z,p] (capped at 0.50).
func record_sale(zone_id: String, product_id: String, qty: int) -> void:
	if qty <= 0:
		return
	_apply_decay()
	var k := float(EconomyData.section(_products(), product_id).get("k", 0.0))
	var cap := float(EconomyData.section(_cfg(), "saturation").get("cap", 0.5))
	if not saturation.has(zone_id):
		saturation[zone_id] = {}
	var row: Dictionary = saturation[zone_id]
	row[product_id] = minf(float(row.get(product_id, 0.0)) + k * qty, cap)
	price_changed.emit(zone_id, product_id)


func _apply_decay() -> void:
	var now := DayClock.now()
	var dt := now - _last_tick
	_last_tick = now
	if dt <= 0.0:
		return
	var tau := float(EconomyData.section(_cfg(), "saturation").get("tau_hours", 6.0))
	var dh := dt / DayClock.seconds_per_hour()
	for zone_id: String in saturation.keys():
		var row: Dictionary = saturation[zone_id]
		for p: String in row.keys():
			var s := float(row[p])
			if s > 0.0:
				row[p] = compute_decay(s, dh, tau) if s > 0.0005 else 0.0


func _process(delta: float) -> void:
	_tick_accum += delta
	if _tick_accum < float(EconomyData.section(_cfg(), "saturation").get("tick_s", 1.0)):
		return
	_tick_accum = 0.0
	tick()


## Decays saturation from the absolute game time and ends expired events.
func tick() -> void:
	_apply_decay()
	var now := DayClock.now()
	for i in range(active_events.size() - 1, -1, -1):
		if float(active_events[i].get("ends_at", 0.0)) <= now:
			var id := str(active_events[i].get("id", ""))
			active_events.remove_at(i)
			event_ended.emit(id)


# --- Demand and events ----------------------------------------------------

func _on_day_started(_day: int) -> void:
	daily_update()


## 06:00: random walk of D[p] (±0.03, clamp 0.85–1.20) and the daily event roll (60%, max 1 per day).
func daily_update() -> void:
	var dcfg := EconomyData.section(_cfg(), "demand")
	var walk := float(dcfg.get("daily_walk", 0.03))
	for p: String in demand.keys():
		demand[p] = clampf(float(demand[p]) + _rng.randf_range(-walk, walk), float(dcfg.get("min", 0.85)), float(dcfg.get("max", 1.2)))
	var ecfg := EconomyData.section(_cfg(), "events")
	if _rng.randf() < float(ecfg.get("daily_chance", 0.6)):
		var list: Array = ecfg.get("list", [])
		if not list.is_empty():
			start_event(str((list[_rng.randi_range(0, list.size() - 1)] as Dictionary).get("id", "")))


func _event_config(event_id: String) -> Dictionary:
	var list: Array = EconomyData.section(_cfg(), "events").get("list", [])
	for ev: Dictionary in list:
		if str(ev.get("id", "")) == event_id:
			return ev
	return {}


func start_event(event_id: String) -> bool:
	var cfg := _event_config(event_id)
	if cfg.is_empty():
		return false
	for ev: Dictionary in active_events:
		if str(ev.get("id", "")) == event_id:
			return false
	var ends_at := DayClock.now() + float(cfg.get("hours", 24)) * DayClock.seconds_per_hour()
	active_events.append({"id": event_id, "ends_at": ends_at})
	var key := str(cfg.get("news_key", ""))
	if key != "":
		GameState.push_notification(tr(key), "info")
	event_started.emit(event_id)
	return true


func is_event_active(event_id: String) -> bool:
	for ev: Dictionary in active_events:
		if str(ev.get("id", "")) == event_id:
			return true
	return false


## E.g. RE-05 Form 27-B closes the Dock Supplier for 12 in-game hours.
func is_shop_closed(shop_id: String) -> bool:
	for ev: Dictionary in active_events:
		var shops: Array = _event_config(str(ev.get("id", ""))).get("close_shops", [])
		if shop_id in shops:
			return true
	return false


func set_reputation(faction_id: String, value: int) -> void:
	reputation[faction_id] = clampi(value, -100, 100)


# --- Save hooks -----------------------------------------------------------

func get_save_state() -> Dictionary:
	_apply_decay()
	return {
		"demand": demand.duplicate(),
		"saturation": saturation.duplicate(true),
		"reputation": reputation.duplicate(),
		"active_events": active_events.duplicate(true),
		"last_tick": _last_tick,
	}


func load_save_state(d: Dictionary) -> void:
	reset()
	var dem: Variant = d.get("demand", {})
	if dem is Dictionary:
		for p: String in (dem as Dictionary).keys():
			demand[p] = float((dem as Dictionary)[p])
	var sat: Variant = d.get("saturation", {})
	if sat is Dictionary:
		for zone_id: String in (sat as Dictionary).keys():
			var row: Variant = (sat as Dictionary)[zone_id]
			if row is Dictionary:
				var clean := {}
				for p: String in (row as Dictionary).keys():
					clean[p] = clampf(float((row as Dictionary)[p]), 0.0, 1.0)
				saturation[zone_id] = clean
	var rep: Variant = d.get("reputation", {})
	if rep is Dictionary:
		for f: String in (rep as Dictionary).keys():
			reputation[f] = int((rep as Dictionary)[f])
	var evs: Variant = d.get("active_events", [])
	if evs is Array:
		for ev: Variant in evs:
			if ev is Dictionary:
				active_events.append({"id": str((ev as Dictionary).get("id", "")), "ends_at": float((ev as Dictionary).get("ends_at", 0.0))})
	# Absolute game time, so the result does not depend on whether "day_clock" is loaded before or after.
	_last_tick = float(d.get("last_tick", DayClock.now()))
