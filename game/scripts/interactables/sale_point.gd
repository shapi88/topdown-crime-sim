extends "res://scripts/interactables/interactable.gd"
## "Ponto de Venda nas Docas" — vende todo o stock transportado ao preço embalado do GDD
## (Erva do Cais 60 €/un., +20% à noite) e gera Heat por unidade (+5 por venda de Erva).
## HOOK IA: substituir por clientes/pedidos dinâmicos (telemóvel) no Sprint 2.
## HOOK ÁUDIO: res://assets/audio/sfx/sale_cash.wav

const ProductDB := preload("res://scripts/data/product_db.gd")

@export var product_id: String = "prod_erva"

var _time: float = 0.0


func _ready() -> void:
	if display_name == "":
		display_name = "Ponto de Venda nas Docas"
	_setup_interactable()
	_make_world_label(display_name, -64.0, Color(0.6, 1, 0.6))


func unit_price() -> int:
	return roundi(ProductDB.sale_price(product_id, true) * GameState.sale_multiplier())


func get_prompt(_player: Node) -> String:
	var count := GameState.get_product(product_id)
	var product_name := ProductDB.display_name(product_id)
	if count <= 0:
		return "%s: não tens %s para vender" % [display_name, product_name]
	return "[%s] Vender %d × %s (%d €)" % [GameState.key_label("interact"), count, product_name, unit_price() * count]


func interact(_player: Node) -> void:
	var product_name := ProductDB.display_name(product_id)
	var count := GameState.remove_product(product_id, GameState.get_product(product_id))
	if count <= 0:
		GameState.push_notification("Não tens %s para vender." % product_name, "warning")
		return
	var total := unit_price() * count
	GameState.add_money(total)
	var msg := "+%d € — vendeste %d × %s" % [total, count, product_name]
	if GameState.is_night():
		msg += " (bónus noturno +20%)"
	GameState.push_notification(msg, "money")
	GameState.add_heat(ProductDB.heat_per_sale(product_id) * count, "Venda suspeita!")


func _process(delta: float) -> void:
	_time += delta
	queue_redraw()


func _draw() -> void:
	var pulse := 0.4 + 0.25 * sin(_time * 4.0)
	draw_circle(Vector2.ZERO, 34.0, Color(0.3, 1, 0.4, 0.08))
	draw_arc(Vector2.ZERO, 34.0, 0.0, TAU, 40, Color(0.4, 1, 0.5, pulse), 2.0)
	# Cliente (NPC procedural). HOOK ARTE: res://assets/art/characters/cliente_*.png
	draw_circle(Vector2(2, 3), 12.0, Color(0, 0, 0, 0.3))
	draw_circle(Vector2.ZERO, 10.0, Color(0.5, 0.2, 0.25))
	draw_circle(Vector2.ZERO, 5.5, Color(0.8, 0.62, 0.48))
	draw_circle(Vector2(0, -26), 9.0, Color(0.1, 0.4, 0.15, 0.9))
	draw_string(ThemeDB.fallback_font, Vector2(-5, -21), "€", HORIZONTAL_ALIGNMENT_LEFT, -1, 14, Color(1, 1, 1))
