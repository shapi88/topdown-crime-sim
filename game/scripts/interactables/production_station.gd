extends "res://scripts/interactables/interactable.gd"
## Estação de produção "Armazém clandestino" (Armazém 4B — GDD §2 e §3.2).
## Cada ciclo compra os ingredientes + 1 embalagem e produz o produto já embalado.
## Sprint 1: só "prod_erva" (1× mat_folha 20 + embalagem 3 = 23, 8 s, 1 unidade).
## HOOK ARTE: bancada em res://assets/art/props/bancada_producao.png
## HOOK ÁUDIO: res://assets/audio/sfx/production_start.wav / production_done.wav

const ProductDB := preload("res://scripts/data/product_db.gd")

@export var product_id: String = "prod_erva"
@export var max_queue: int = 6

var _queue: int = 0
var _progress: float = 0.0
var _time: float = 0.0
var _status_label: Label


func _ready() -> void:
	if display_name == "":
		display_name = "Armazém clandestino"
	_setup_interactable()
	_make_world_label(display_name, -62.0, Color(1, 0.85, 0.55))
	_status_label = _make_world_label("", 20.0, Color(0.8, 1, 0.8))


func get_prompt(_player: Node) -> String:
	var product_name := ProductDB.display_name(product_id)
	var cost := ProductDB.batch_cost(product_id)
	if not ProductDB.is_enabled(product_id):
		return "Receita bloqueada: %s" % product_name
	if GameState.free_carry_space() - _queue <= 0:
		return "Mochila cheia (%d/%d)" % [GameState.carried_total(), GameState.carry_capacity]
	if _queue >= max_queue:
		return "Bancada ocupada (%d em produção)" % _queue
	if not GameState.can_afford(cost):
		return "Sem dinheiro: produzir %s custa %s" % [product_name, GameState.format_money(cost)]
	var key := GameState.key_label("interact")
	if _queue > 0:
		return "[%s] Produzir mais 1 %s (%s) — %d em curso" % [key, product_name, GameState.format_money(cost), _queue]
	return "[%s] Produzir %s (%s)" % [key, product_name, GameState.format_money(cost)]


func interact(_player: Node) -> void:
	var product_name := ProductDB.display_name(product_id)
	var cost := ProductDB.batch_cost(product_id)
	if not ProductDB.is_enabled(product_id):
		GameState.push_notification("Ainda não sabes produzir %s." % product_name, "warning")
		return
	if GameState.free_carry_space() - _queue <= 0:
		GameState.push_notification("A mochila está cheia. Vai vender primeiro!", "warning")
		return
	if _queue >= max_queue:
		return
	if not GameState.spend_money(cost):
		GameState.push_notification("Precisas de %s para produzir." % GameState.format_money(cost), "warning")
		return
	_queue += 1
	GameState.push_notification("Produção iniciada: 1 × %s (−%s)" % [product_name, GameState.format_money(cost)], "info")


func _process(delta: float) -> void:
	_time += delta
	if _queue > 0:
		_progress += delta / ProductDB.production_time(product_id)
		if _progress >= 1.0:
			_progress = 0.0
			_queue -= 1
			var added := GameState.add_product(product_id, ProductDB.yield_amount(product_id))
			if added > 0:
				GameState.push_notification("+%d × %s pronto (embalado)" % [added, ProductDB.display_name(product_id)], "money")
			else:
				GameState.push_notification("Lote perdido: mochila cheia.", "warning")
	_status_label.text = ("A produzir… %d em fila" % _queue) if _queue > 0 else ""
	queue_redraw()


func _draw() -> void:
	var pulse := 0.35 + 0.2 * sin(_time * 3.0)
	draw_arc(Vector2.ZERO, 38.0, 0.0, TAU, 40, Color(1, 0.85, 0.3, pulse), 2.0)
	draw_rect(Rect2(-28, -16, 56, 32), Color(0, 0, 0, 0.3))
	draw_rect(Rect2(-26, -15, 52, 28), Color(0.33, 0.23, 0.15))
	draw_rect(Rect2(-22, -11, 44, 20), Color(0.5, 0.38, 0.24))
	draw_circle(Vector2(-10, -1), 5.0, Color(0.3, 0.6, 0.25))
	draw_circle(Vector2(-3, 3), 3.0, Color(0.35, 0.65, 0.3))
	draw_rect(Rect2(6, -7, 12, 12), Color(0.82, 0.8, 0.74))
	if _queue > 0:
		draw_rect(Rect2(-30, -34, 60, 10), Color(0, 0, 0, 0.75))
		draw_rect(Rect2(-28, -32, 56.0 * _progress, 6), Color(0.35, 0.9, 0.35))
