extends CanvasLayer
## HUD: dinheiro, stock, relógio dia/noite, estrelas de procura + Heat, velocímetro e integridade do carro,
## prompt de contexto ao centro em baixo, legenda de controlos e notificações (toasts) que desaparecem.
## Construído em código para manter o .tscn mínimo.
## ARTE: ícones de res://assets/art/ui/hud_icons.tres (dinheiro, produto, estrelas); fallback sem ícones.
## ÁUDIO: sfx_order_notify.tres (bus UI) nas notificações; a venda toca o seu próprio som.

const ProductDB := preload("res://scripts/data/product_db.gd")
const WantedStars := preload("res://scripts/ui/wanted_stars.gd")
const SfxLibrary := preload("res://scripts/audio/sfx_library.gd")
const ArtLibrary := preload("res://scripts/art/art_library.gd")
const MONEY_MIN_WIDTH := 170.0 # cabe "999 999 WKC" a 28 px sem cortar
const TOAST_TIME := 3.0
const MAX_TOASTS := 5
const KIND_COLORS := {
	"info": Color(1, 1, 1),
	"money": Color(0.55, 1, 0.55),
	"warning": Color(1, 0.78, 0.35),
	"police": Color(1, 0.45, 0.45),
}

var _money_label: Label
var _stock_label: Label
var _clock_label: Label
var _objective_label: Label
var _stars: WantedStars
var _wanted_title: Label
var _heat_bar: ProgressBar
var _vehicle_panel: PanelContainer
var _vehicle_name_label: Label
var _speed_label: Label
var _hp_bar: ProgressBar
var _hp_fill: StyleBoxFlat
var _prompt_panel: PanelContainer
var _prompt_label: Label
var _toast_box: VBoxContainer


func _ready() -> void:
	layer = 5
	var root := Control.new()
	root.name = "Root"
	root.set_anchors_preset(Control.PRESET_FULL_RECT)
	root.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(root)
	_build_top_left(root)
	_build_top_right(root)
	_build_vehicle_panel(root)
	_build_prompt(root)
	_build_toasts(root)
	_build_legend(root)
	GameState.money_changed.connect(_on_money_changed)
	GameState.inventory_changed.connect(_on_inventory_changed)
	GameState.wanted_level_changed.connect(_on_wanted_level_changed)
	GameState.notification_pushed.connect(_on_notification)
	GameState.interaction_prompt_changed.connect(_on_prompt_changed)
	GameState.vehicle_changed.connect(_on_vehicle_changed)
	_on_money_changed(GameState.money)
	_on_inventory_changed()
	_on_wanted_level_changed(GameState.wanted_level)
	_on_prompt_changed("")
	_on_vehicle_changed(GameState.active_vehicle)


# --- Construção -----------------------------------------------------------

func _make_panel(bg: Color = Color(0, 0, 0, 0.55)) -> PanelContainer:
	var panel := PanelContainer.new()
	var style := StyleBoxFlat.new()
	style.bg_color = bg
	style.set_corner_radius_all(6)
	style.content_margin_left = 12
	style.content_margin_right = 12
	style.content_margin_top = 6
	style.content_margin_bottom = 6
	panel.add_theme_stylebox_override("panel", style)
	panel.mouse_filter = Control.MOUSE_FILTER_IGNORE
	return panel


func _make_label(text: String, font_size: int, color: Color = Color.WHITE) -> Label:
	var label := Label.new()
	label.text = text
	label.add_theme_font_size_override("font_size", font_size)
	label.add_theme_color_override("font_color", color)
	label.add_theme_color_override("font_outline_color", Color(0, 0, 0, 0.8))
	label.add_theme_constant_override("outline_size", 3)
	label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	return label


func _make_bar(width: float, color: Color, max_value: float) -> ProgressBar:
	var bar := ProgressBar.new()
	bar.custom_minimum_size = Vector2(width, 10)
	bar.show_percentage = false
	bar.min_value = 0.0
	bar.max_value = max_value
	var bg := StyleBoxFlat.new()
	bg.bg_color = Color(0.1, 0.1, 0.1, 0.8)
	var fill := StyleBoxFlat.new()
	fill.bg_color = color
	bar.add_theme_stylebox_override("background", bg)
	bar.add_theme_stylebox_override("fill", fill)
	bar.mouse_filter = Control.MOUSE_FILTER_IGNORE
	return bar


## Linha com ícone do atlas hud_icons (se existir) + conteúdo.
func _icon_row(icon_index: int, content: Control) -> Control:
	var icon_tex := ArtLibrary.hud_icon(icon_index)
	if icon_tex == null:
		return content
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 8)
	row.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var icon := TextureRect.new()
	icon.texture = icon_tex
	icon.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	icon.custom_minimum_size = Vector2(32, 32)
	icon.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	icon.mouse_filter = Control.MOUSE_FILTER_IGNORE
	row.add_child(icon)
	row.add_child(content)
	return row


func _build_top_left(root: Control) -> void:
	var panel := _make_panel()
	panel.position = Vector2(16, 16)
	root.add_child(panel)
	var box := VBoxContainer.new()
	panel.add_child(box)
	_money_label = _make_label(GameState.format_money(GameState.money), 28, Color(0.55, 1, 0.55))
	_money_label.custom_minimum_size = Vector2(MONEY_MIN_WIDTH, 0)
	_money_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	box.add_child(_icon_row(ArtLibrary.ICON_MONEY, _money_label))
	_stock_label = _make_label("", 16)
	_stock_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	box.add_child(_icon_row(ArtLibrary.ICON_PRODUCT, _stock_label))
	_clock_label = _make_label("", 14, Color(0.85, 0.85, 0.9))
	box.add_child(_clock_label)
	_objective_label = _make_label("Objetivo: juntar %s para pagar ao Tio Brito" % GameState.format_money(GameState.DEBT_TARGET), 13, Color(1, 0.85, 0.55))
	box.add_child(_objective_label)


func _build_top_right(root: Control) -> void:
	var panel := _make_panel()
	panel.set_anchors_preset(Control.PRESET_TOP_RIGHT)
	panel.grow_horizontal = Control.GROW_DIRECTION_BEGIN
	panel.offset_left = -16
	panel.offset_right = -16
	panel.offset_top = 16
	panel.offset_bottom = 16
	root.add_child(panel)
	var box := VBoxContainer.new()
	box.alignment = BoxContainer.ALIGNMENT_CENTER
	panel.add_child(box)
	var title := _make_label("PROCURA", 12, Color(0.8, 0.8, 0.8))
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	box.add_child(title)
	_stars = WantedStars.new()
	box.add_child(_stars)
	_wanted_title = _make_label("Limpo", 14)
	_wanted_title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	box.add_child(_wanted_title)
	_heat_bar = _make_bar(102, Color(1, 0.4, 0.2), GameState.HEAT_MAX)
	box.add_child(_heat_bar)


func _build_vehicle_panel(root: Control) -> void:
	_vehicle_panel = _make_panel()
	_vehicle_panel.set_anchors_preset(Control.PRESET_BOTTOM_LEFT)
	_vehicle_panel.grow_vertical = Control.GROW_DIRECTION_BEGIN
	_vehicle_panel.offset_left = 16
	_vehicle_panel.offset_right = 16
	_vehicle_panel.offset_top = -16
	_vehicle_panel.offset_bottom = -16
	root.add_child(_vehicle_panel)
	var box := VBoxContainer.new()
	_vehicle_panel.add_child(box)
	_vehicle_name_label = _make_label("", 14, Color(0.85, 0.85, 0.9))
	box.add_child(_vehicle_name_label)
	_speed_label = _make_label("0 km/h", 30)
	box.add_child(_speed_label)
	box.add_child(_make_label("Integridade", 12, Color(0.8, 0.8, 0.8)))
	_hp_bar = _make_bar(170, Color(0.35, 0.9, 0.35), 100.0)
	_hp_fill = _hp_bar.get_theme_stylebox("fill") as StyleBoxFlat
	box.add_child(_hp_bar)


func _build_prompt(root: Control) -> void:
	_prompt_panel = _make_panel(Color(0, 0, 0, 0.7))
	_prompt_panel.set_anchors_preset(Control.PRESET_CENTER_BOTTOM)
	_prompt_panel.grow_horizontal = Control.GROW_DIRECTION_BOTH
	_prompt_panel.grow_vertical = Control.GROW_DIRECTION_BEGIN
	_prompt_panel.offset_left = 0
	_prompt_panel.offset_right = 0
	_prompt_panel.offset_top = -70
	_prompt_panel.offset_bottom = -70
	root.add_child(_prompt_panel)
	_prompt_label = _make_label("", 20, Color(1, 0.95, 0.75))
	_prompt_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_prompt_panel.add_child(_prompt_label)


func _build_toasts(root: Control) -> void:
	_toast_box = VBoxContainer.new()
	_toast_box.set_anchors_preset(Control.PRESET_CENTER_TOP)
	_toast_box.grow_horizontal = Control.GROW_DIRECTION_BOTH
	_toast_box.offset_left = -300
	_toast_box.offset_right = 300
	_toast_box.offset_top = 16
	_toast_box.offset_bottom = 16
	_toast_box.alignment = BoxContainer.ALIGNMENT_BEGIN
	_toast_box.add_theme_constant_override("separation", 6)
	_toast_box.mouse_filter = Control.MOUSE_FILTER_IGNORE
	root.add_child(_toast_box)


func _build_legend(root: Control) -> void:
	var panel := _make_panel(Color(0, 0, 0, 0.4))
	panel.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
	panel.grow_horizontal = Control.GROW_DIRECTION_BEGIN
	panel.grow_vertical = Control.GROW_DIRECTION_BEGIN
	panel.offset_left = -16
	panel.offset_right = -16
	panel.offset_top = -16
	panel.offset_bottom = -16
	root.add_child(panel)
	var legend := _make_label(
		"WASD/Setas: mover/conduzir   E: interagir   F: entrar/sair do carro\n" +
		"Espaço: travão de mão (drift)   R: repor carro   Esc: pausa   F5/F9: guardar/carregar",
		12, Color(0.85, 0.85, 0.85, 0.9))
	panel.add_child(legend)


# --- Atualização ----------------------------------------------------------

func _process(_delta: float) -> void:
	var phase := "Noite (+20% nas vendas)" if GameState.is_night() else "Dia"
	_clock_label.text = "%s · Dia %d · %s · %s" % [GameState.current_district, GameState.day_count, GameState.clock_string(), phase]
	_stars.set_blinking(GameState.is_cooling_down())
	_heat_bar.value = GameState.heat
	var vehicle := GameState.active_vehicle
	if vehicle != null and is_instance_valid(vehicle):
		_speed_label.text = "%d km/h" % int(vehicle.call("get_speed_kmh"))
		var hp := float(vehicle.get("hp"))
		var max_hp := float(vehicle.get("max_hp"))
		_hp_bar.max_value = max_hp
		_hp_bar.value = hp
		var ratio := clampf(hp / max_hp, 0.0, 1.0)
		_hp_fill.bg_color = Color(0.9, 0.25, 0.2).lerp(Color(0.35, 0.9, 0.35), ratio)


func _on_money_changed(amount: int) -> void:
	_money_label.text = GameState.format_money(amount)


func _on_inventory_changed() -> void:
	var lines: Array[String] = ["Mochila: %d/%d" % [GameState.carried_total(), GameState.carry_capacity]]
	for id in ProductDB.enabled_products():
		lines.append("%s: %d" % [ProductDB.display_name(id), GameState.get_product(id)])
	_stock_label.text = "\n".join(lines)


func _on_wanted_level_changed(level: int) -> void:
	_stars.set_level(level)
	_wanted_title.text = GameState.wanted_title(level)


func _on_prompt_changed(text: String) -> void:
	_prompt_label.text = text
	_prompt_panel.visible = text != ""


func _on_vehicle_changed(vehicle: Node2D) -> void:
	_vehicle_panel.visible = vehicle != null
	if vehicle != null:
		_vehicle_name_label.text = str(vehicle.get("vehicle_name"))


func _on_notification(text: String, kind: String) -> void:
	if kind != "money": # as vendas (kind "money") já tocam sfx_sale_cash
		SfxLibrary.play_ui(self, SfxLibrary.ORDER_NOTIFY, -4.0)
	var panel := _make_panel(Color(0, 0, 0, 0.65))
	panel.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	var color: Color = KIND_COLORS.get(kind, Color.WHITE)
	panel.add_child(_make_label(text, 17, color))
	_toast_box.add_child(panel)
	while _toast_box.get_child_count() > MAX_TOASTS:
		var oldest := _toast_box.get_child(0)
		_toast_box.remove_child(oldest)
		oldest.queue_free()
	var tw := panel.create_tween()
	tw.tween_interval(TOAST_TIME)
	tw.tween_property(panel, "modulate:a", 0.0, 0.6)
	tw.tween_callback(panel.queue_free)
