extends "res://scripts/interactables/interactable.gd"
## Uncle Bertie Bonds's lockbox (Tio Brito) at Warehouse 4B: pays the debt (autoload "Debt").
## Pays the whole remaining debt when the player can afford it, otherwise everything they carry.
## ART HOOK: lockbox prop sprite — procedural drawing for now.

var _time: float = 0.0


func _ready() -> void:
	if display_name == "":
		display_name = "DEBT_BOX_NAME"
	_setup_interactable()
	_make_world_label(get_display_name(), -44.0, Color(1, 0.85, 0.55))


func get_prompt(_player: Node) -> String:
	if Debt.paid:
		return tr("PROMPT_DEBT_PAID")
	if Debt.failed:
		return tr("PROMPT_DEBT_FAILED")
	var due := tr("DEBT_DUE") % [Debt.due_day, Debt.days_left()]
	if GameState.money <= 0:
		return tr("PROMPT_DEBT_STATUS") % [GameState.format_money(Debt.remaining), due]
	var amount := mini(GameState.money, Debt.remaining)
	return tr("PROMPT_DEBT_PAY") % [GameState.key_label("interact"), GameState.format_money(amount), GameState.format_money(Debt.remaining), due]


func interact(_player: Node) -> void:
	if Debt.paid or Debt.failed:
		return
	if Debt.pay(Debt.remaining) <= 0:
		GameState.push_notification(tr("NOTIF_NEED_MONEY") % GameState.format_money(Debt.remaining), "warning")


func _process(delta: float) -> void:
	_time += delta
	queue_redraw()


func _draw() -> void:
	draw_rect(Rect2(-12, -10, 24, 20), Color(0, 0, 0, 0.3))
	draw_rect(Rect2(-11, -11, 22, 18), Color(0.35, 0.33, 0.3))
	draw_rect(Rect2(-11, -11, 22, 5), Color(0.5, 0.47, 0.42))
	draw_circle(Vector2(0, 1), 3.0, Color(0.95, 0.75, 0.2))
	draw_arc(Vector2.ZERO, 22.0, 0.0, TAU, 28, Color(1, 0.8, 0.3, 0.3 + 0.2 * sin(_time * 3.0)), 2.0)
