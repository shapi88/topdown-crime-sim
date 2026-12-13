extends "res://scripts/interactables/interactable.gd"
## Customer NPC spawned by scripts/economy/client_spawner.gd (docs/design/SYSTEM_ECONOMY_MARKET.md §3).
## Idle customers stand at drop-off points on the sidewalk (not interactable). A customer with an order
## waits for the player, who sells the ordered doses at the price fixed when the order was created.
## The order times out (archetype time limit) and the customer leaves; no WKC penalty.
## Minimap: while it has an order it is in group "minimap_poi" with poi_type "client".
## ART: res://assets/art/sprites/npc_client.tres (64×32, idle/asking), tinted per archetype; procedural fallback.

const EconomyData := preload("res://scripts/economy/economy_data.gd")
const ProductDB := preload("res://scripts/data/product_db.gd")
const ArtLibrary := preload("res://scripts/art/art_library.gd")
const SfxLibrary := preload("res://scripts/audio/sfx_library.gd")
const TINTS := {
	"cust_dockhand": Color(0.75, 0.85, 1.0),
	"cust_nightowl": Color(0.85, 0.7, 1.0),
	"cust_consultant": Color(1.0, 1.0, 0.8),
	"cust_regular": Color(0.8, 1.0, 0.8),
	"cust_highroller": Color(1.0, 0.85, 0.6),
	"cust_bargain": Color(1.0, 0.8, 0.8),
}

signal order_completed(client: Node, order: Dictionary)
signal order_expired(client: Node, order: Dictionary)

var client_id: int = 0
var zone_id: String = ""
var archetype: String = ""
var order: Dictionary = {}
var poi_type: String = "client"
var leaving: bool = false
var leave_time: float = 2.5
var _leave_dir: Vector2 = Vector2.DOWN
var _leave_t: float = 0.0
var _time: float = 0.0
var _sprite: Sprite2D = null
var _timer_label: Label


func _ready() -> void:
	_setup_interactable()
	monitorable = false
	add_to_group("clients")
	set_meta("poi_type", poi_type)
	var shape := CircleShape2D.new()
	shape.radius = 34.0
	var cs := CollisionShape2D.new()
	cs.shape = shape
	add_child(cs)
	var tex := ArtLibrary.load_texture(ArtLibrary.NPC_CLIENT)
	if tex != null:
		_sprite = Sprite2D.new()
		_sprite.texture = tex
		_sprite.hframes = 2
		_sprite.rotation = -PI / 2.0 + float(client_id % 4) * PI / 2.0
		add_child(_sprite)
	_timer_label = _make_world_label("", -50.0, Color(1, 0.9, 0.45))
	_timer_label.add_theme_font_size_override("font_size", 11)
	_apply_order_state()


func has_order() -> bool:
	return not order.is_empty() and not leaving


func set_order(new_order: Dictionary) -> void:
	order = new_order
	archetype = str(order.get("archetype", archetype))
	_apply_order_state()


func _apply_order_state() -> void:
	var active := has_order()
	set_deferred("monitorable", active)
	if active:
		add_to_group("minimap_poi")
	elif is_in_group("minimap_poi"):
		remove_from_group("minimap_poi")
	if _sprite != null:
		_sprite.frame = 1 if active else 0
		_sprite.modulate = TINTS.get(archetype, Color.WHITE)


func time_left() -> float:
	if order.is_empty():
		return 0.0
	return maxf(float(order.get("expires_at", 0.0)) - DayClock.now(), 0.0)


func archetype_name() -> String:
	var arche := EconomyData.section(EconomyData.section(EconomyData.customers_config(), "archetypes"), archetype)
	var key := str(arche.get("name_key", ""))
	return tr(key) if key != "" else archetype


static func _mmss(seconds: float) -> String:
	var s := maxi(ceili(seconds), 0)
	return "%d:%02d" % [floori(s / 60.0), s % 60]


func get_prompt(_player: Node) -> String:
	if not has_order():
		return ""
	var product := str(order.get("product", ""))
	var qty := int(order.get("qty", 0))
	var have := GameState.get_product(product)
	var offer := GameState.format_money(int(order.get("offer", 0)))
	if have >= qty:
		return tr("PROMPT_CLIENT_SELL") % [GameState.key_label("interact"), qty, ProductDB.display_name(product), offer,
			GameState.format_money(int(order.get("unit", 0))), _mmss(time_left())]
	return tr("PROMPT_CLIENT_NEED") % [archetype_name(), qty, ProductDB.display_name(product), offer, have]


func interact(_player: Node) -> void:
	if not has_order():
		return
	var product := str(order.get("product", ""))
	var qty := int(order.get("qty", 0))
	if GameState.get_product(product) < qty:
		GameState.push_notification(tr("NOTIF_CLIENT_NEED") % [qty, ProductDB.display_name(product)], "warning")
		return
	var done := order
	order = {}
	GameState.remove_product(product, qty)
	var offer := int(done.get("offer", 0))
	GameState.add_money(offer)
	Market.record_sale(zone_id, product, qty)
	SfxLibrary.play_ui(self, SfxLibrary.SALE_CASH)
	GameState.push_notification(tr("NOTIF_ORDER_DONE") % [GameState.format_money(offer), qty, ProductDB.display_name(product)], "money")
	GameState.add_heat(ProductDB.heat_per_sale(product) * qty, tr("NOTIF_SUSPICIOUS_SALE"))
	order_completed.emit(self, done)
	leave()


func leave() -> void:
	if leaving:
		return
	leaving = true
	order = {}
	_apply_order_state()
	_leave_dir = Vector2.RIGHT.rotated(randf() * TAU)


func _process(delta: float) -> void:
	_time += delta
	if leaving:
		_leave_t += delta
		position += _leave_dir * 70.0 * delta
		modulate.a = clampf(1.0 - _leave_t / maxf(leave_time, 0.01), 0.0, 1.0)
		if _leave_t >= leave_time:
			queue_free()
		return
	if has_order() and DayClock.now() >= float(order.get("expires_at", 0.0)):
		var expired := order
		order = {}
		GameState.push_notification(tr("NOTIF_ORDER_EXPIRED") % archetype_name(), "warning")
		order_expired.emit(self, expired)
		leave()
		return
	_timer_label.text = _mmss(time_left()) if has_order() else ""
	queue_redraw()


func _draw() -> void:
	if _sprite == null:
		var tint: Color = TINTS.get(archetype, Color.WHITE)
		draw_circle(Vector2(2, 3), 11.0, Color(0, 0, 0, 0.3))
		draw_circle(Vector2.ZERO, 10.0, Color(0.35, 0.4, 0.5) * tint)
		draw_circle(Vector2.ZERO, 5.5, Color(0.8, 0.62, 0.48))
	if has_order():
		var bob := sin(_time * 4.0) * 2.0
		draw_circle(Vector2(0, -28 + bob), 9.0, Color(0.95, 0.75, 0.15, 0.95))
		draw_rect(Rect2(-1.5, -34 + bob, 3, 7), Color(0.1, 0.1, 0.1))
		draw_rect(Rect2(-1.5, -25 + bob, 3, 3), Color(0.1, 0.1, 0.1))
		draw_arc(Vector2.ZERO, 30.0, 0.0, TAU, 32, Color(1, 0.85, 0.3, 0.35 + 0.2 * sin(_time * 4.0)), 2.0)
