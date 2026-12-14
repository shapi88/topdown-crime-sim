extends "res://scripts/interactables/interactable.gd"
## "Dockside Sale Point" — sells all carried stock at the current market price of its zone
## (Market autoload: base 60/unit for Dock Weed with demand, zone, saturation, competition, events and the
## night bonus) and generates Heat per unit (+5 per Dock Weed sale). Each sale adds saturation to the zone.
## Sprint 2: customers with orders come from scripts/economy/client_spawner.gd.
## AUDIO: sfx_sale_cash.tres (UI bus) on sale.
## ART: client with res://assets/art/sprites/npc_client.tres (procedural fallback).

const ProductDB := preload("res://scripts/data/product_db.gd")
const SfxLibrary := preload("res://scripts/audio/sfx_library.gd")
const ArtLibrary := preload("res://scripts/art/art_library.gd")

@export var product_id: String = "prod_erva"

var _time: float = 0.0
var _has_client_sprite: bool = false


func _ready() -> void:
	add_to_group("minimap_poi")
	set_meta("minimap_icon", "client")
	if display_name == "":
		display_name = "SALE_POINT_NAME"
	_setup_interactable()
	_make_world_label(get_display_name(), -64.0, Color(0.6, 1, 0.6))
	var client_tex := ArtLibrary.load_texture(ArtLibrary.NPC_CLIENT)
	if client_tex != null:
		var sprite := Sprite2D.new()
		sprite.texture = client_tex
		sprite.hframes = 2
		sprite.frame = 1 # asking
		sprite.rotation = -PI / 2.0 # facing up, towards whoever arrives from the quay
		add_child(sprite)
		_has_client_sprite = true


func zone_id() -> String:
	return str(Market.zone_at(global_position))


func unit_price() -> int:
	return int(Market.unit_price(product_id, zone_id()))


func get_prompt(_player: Node) -> String:
	var count := GameState.get_product(product_id)
	var product_name := ProductDB.display_name(product_id)
	if count <= 0:
		return tr("PROMPT_NO_STOCK") % [get_display_name(), product_name]
	var unit := unit_price()
	var prompt := tr("PROMPT_SELL") % [GameState.key_label("interact"), count, product_name, GameState.format_money(unit * count)]
	prompt += tr("PROMPT_SELL_UNIT_PRICE") % GameState.format_money(unit)
	if Market.is_saturated(zone_id(), product_id):
		prompt += tr("PRICE_HINT_SATURATED")
	return prompt


func interact(_player: Node) -> void:
	var product_name := ProductDB.display_name(product_id)
	var count := GameState.remove_product(product_id, GameState.get_product(product_id))
	if count <= 0:
		GameState.push_notification(tr("NOTIF_NO_STOCK") % product_name, "warning")
		return
	var total := unit_price() * count
	GameState.add_money(total)
	Market.record_sale(zone_id(), product_id, count)
	var msg := tr("NOTIF_SALE") % [GameState.format_money(total), count, product_name]
	if GameState.is_night():
		msg += tr("SALE_NIGHT_BONUS")
	GameState.push_notification(msg, "money")
	SfxLibrary.play_ui(self, SfxLibrary.SALE_CASH)
	GameState.add_heat(ProductDB.heat_per_sale(product_id) * count, tr("NOTIF_SUSPICIOUS_SALE"))
	GameState.sale_completed.emit(total)


func _process(delta: float) -> void:
	_time += delta
	queue_redraw()


func _draw() -> void:
	var pulse := 0.4 + 0.25 * sin(_time * 4.0)
	draw_circle(Vector2.ZERO, 34.0, Color(0.3, 1, 0.4, 0.08))
	draw_arc(Vector2.ZERO, 34.0, 0.0, TAU, 40, Color(0.4, 1, 0.5, pulse), 2.0)
	if not _has_client_sprite:
		# Client (procedural NPC, fallback).
		draw_circle(Vector2(2, 3), 12.0, Color(0, 0, 0, 0.3))
		draw_circle(Vector2.ZERO, 10.0, Color(0.5, 0.2, 0.25))
		draw_circle(Vector2.ZERO, 5.5, Color(0.8, 0.62, 0.48))
	draw_circle(Vector2(0, -26), 9.0, Color(0.1, 0.4, 0.15, 0.9))
	var sym := GameState.CURRENCY_SYMBOL
	var font := ThemeDB.fallback_font
	var w := font.get_string_size(sym, HORIZONTAL_ALIGNMENT_LEFT, -1, 11).x
	draw_string(font, Vector2(-w * 0.5, -22), sym, HORIZONTAL_ALIGNMENT_LEFT, -1, 11, Color(1, 1, 1))
