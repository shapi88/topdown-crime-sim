extends CanvasLayer
## Buy menu of a shop (scripts/economy/shop.gd). Built with containers and the default theme.
## Keyboard / gamepad: up/down choose the item, left/right change the quantity, accept or interact buys,
## cancel closes. Mouse: click an item row to buy it. The game is paused while the menu is open.
## A press cooldown and echo filtering make sure one press never buys twice.

const EconomyData := preload("res://scripts/economy/economy_data.gd")
const MIN_PRESS_INTERVAL_MS := 150
const MAX_QTY := 20

var shop: Node = null
var _rows: Array[Dictionary] = [] # {id, button, qty_label, price_label, owned_label, stock_label}
var _qty: Dictionary = {}
var _money_label: Label
var _status_label: Label
var _last_press_ms: int = -100000
var _was_paused: bool = false


func open(shop_node: Node) -> void:
	shop = shop_node
	layer = 40
	process_mode = Node.PROCESS_MODE_ALWAYS
	_build()
	_was_paused = get_tree().paused
	get_tree().paused = true
	GameState.money_changed.connect(_on_money_changed)
	_refresh()
	if not _rows.is_empty():
		(_rows[0]["button"] as Button).grab_focus()


func close() -> void:
	if not is_inside_tree():
		return
	get_tree().paused = _was_paused
	queue_free()


func _build() -> void:
	var root := Control.new()
	root.set_anchors_preset(Control.PRESET_FULL_RECT)
	root.mouse_filter = Control.MOUSE_FILTER_STOP
	add_child(root)
	var dim := ColorRect.new()
	dim.color = Color(0, 0, 0, 0.45)
	dim.set_anchors_preset(Control.PRESET_FULL_RECT)
	dim.mouse_filter = Control.MOUSE_FILTER_IGNORE
	root.add_child(dim)
	var center := CenterContainer.new()
	center.set_anchors_preset(Control.PRESET_FULL_RECT)
	root.add_child(center)
	var panel := PanelContainer.new()
	panel.custom_minimum_size = Vector2(560, 0)
	center.add_child(panel)
	var margin := MarginContainer.new()
	for side in ["left", "right", "top", "bottom"]:
		margin.add_theme_constant_override("margin_" + side, 14)
	panel.add_child(margin)
	var box := VBoxContainer.new()
	box.add_theme_constant_override("separation", 8)
	margin.add_child(box)
	var header := HBoxContainer.new()
	box.add_child(header)
	var title := Label.new()
	title.text = str(shop.call("get_display_name")).to_upper()
	title.add_theme_font_size_override("font_size", 22)
	title.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	header.add_child(title)
	_money_label = Label.new()
	_money_label.add_theme_font_size_override("font_size", 18)
	_money_label.add_theme_color_override("font_color", Color(0.55, 1, 0.55))
	header.add_child(_money_label)
	box.add_child(HSeparator.new())
	var columns := _make_row_labels(tr("SHOP_COL_ITEM"), tr("SHOP_COL_PRICE"), tr("SHOP_COL_OWNED"), tr("SHOP_COL_STOCK"), tr("SHOP_COL_QTY"))
	for l in columns.get_children():
		(l as Control).modulate = Color(1, 1, 1, 0.6)
	box.add_child(columns)
	for id: String in shop.call("item_ids"):
		box.add_child(_make_item_row(id))
	box.add_child(HSeparator.new())
	_status_label = Label.new()
	_status_label.autowrap_mode = TextServer.AUTOWRAP_WORD
	_status_label.custom_minimum_size = Vector2(520, 0)
	box.add_child(_status_label)
	var hint := Label.new()
	hint.text = tr("SHOP_HINT_PAD") if GameState.using_gamepad else tr("SHOP_HINT_KEYS")
	hint.add_theme_font_size_override("font_size", 13)
	hint.modulate = Color(1, 1, 1, 0.7)
	box.add_child(hint)


func _make_row_labels(a: String, b: String, c: String, d: String, e: String) -> HBoxContainer:
	var row := HBoxContainer.new()
	for spec: Array in [[a, 200], [b, 90], [c, 70], [d, 70], [e, 60]]:
		var l := Label.new()
		l.text = str(spec[0])
		l.custom_minimum_size = Vector2(float(spec[1]), 0)
		row.add_child(l)
	return row


func _make_item_row(id: String) -> HBoxContainer:
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 4)
	var button := Button.new()
	button.custom_minimum_size = Vector2(200, 36)
	button.alignment = HORIZONTAL_ALIGNMENT_LEFT
	button.text = EconomyData.item_label(id)
	button.tooltip_text = EconomyData.item_description(id)
	var icon: Texture2D = shop.call("item_icon", id)
	if icon != null:
		button.icon = icon
	button.pressed.connect(_on_row_pressed.bind(id))
	button.focus_entered.connect(_on_row_focused.bind(id))
	row.add_child(button)
	var price := _cell(row, 90)
	var owned := _cell(row, 70)
	var stock := _cell(row, 70)
	var qty := _cell(row, 60)
	_qty[id] = 1
	_rows.append({"id": id, "button": button, "price_label": price, "owned_label": owned, "stock_label": stock, "qty_label": qty})
	return row


func _cell(row: HBoxContainer, width: float) -> Label:
	var l := Label.new()
	l.custom_minimum_size = Vector2(width, 0)
	l.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	row.add_child(l)
	return l


func _refresh() -> void:
	_money_label.text = GameState.format_money(GameState.money)
	for row: Dictionary in _rows:
		var id: String = row["id"]
		var pack := maxi(int(EconomyData.item(id).get("pack", 1)), 1)
		(row["price_label"] as Label).text = GameState.format_money(int(shop.call("price_of", id)))
		(row["owned_label"] as Label).text = str(int(shop.call("owned", id)))
		(row["stock_label"] as Label).text = str(int((shop.get("stock") as Dictionary).get(id, 0)))
		var qty := int(_qty.get(id, 1))
		(row["qty_label"] as Label).text = ("x%d" % qty) if pack == 1 else ("x%d (%d)" % [qty, qty * pack])


func focused_item() -> String:
	var focus := get_viewport().gui_get_focus_owner()
	for row: Dictionary in _rows:
		if row["button"] == focus:
			return row["id"]
	return "" if _rows.is_empty() else str(_rows[0]["id"])


func _input(event: InputEvent) -> void:
	if not is_inside_tree():
		return
	if event.is_action_pressed("ui_cancel") or event.is_action_pressed("pause"):
		get_viewport().set_input_as_handled()
		close()
	elif event.is_action_pressed("ui_left", true):
		get_viewport().set_input_as_handled()
		change_qty(focused_item(), -1)
	elif event.is_action_pressed("ui_right", true):
		get_viewport().set_input_as_handled()
		change_qty(focused_item(), 1)
	elif event.is_action_pressed("ui_accept") or event.is_action_pressed("interact"):
		get_viewport().set_input_as_handled()
		press_buy(focused_item())


func change_qty(id: String, step: int) -> void:
	if id == "":
		return
	_qty[id] = clampi(int(_qty.get(id, 1)) + step, 1, MAX_QTY)
	_refresh()


func _on_row_pressed(id: String) -> void:
	press_buy(id)


func _on_row_focused(id: String) -> void:
	_status_label.text = EconomyData.item_description(id)


## One press = at most one purchase: echoes are filtered and presses closer than 150 ms are ignored.
func press_buy(id: String) -> int:
	var now := Time.get_ticks_msec()
	if now - _last_press_ms < MIN_PRESS_INTERVAL_MS:
		return -1
	_last_press_ms = now
	if id == "":
		return -1
	var qty := int(_qty.get(id, 1))
	var result: int = shop.call("buy", id, qty)
	var key: String = shop.call("result_key", result)
	if result == 0:
		_status_label.text = tr("NOTIF_SHOP_BOUGHT") % [qty, EconomyData.item_label(id), GameState.format_money(int(shop.call("price_of", id)) * qty)]
	else:
		_status_label.text = tr(key)
	_refresh()
	return result


func _on_money_changed(_amount: int) -> void:
	_refresh()
