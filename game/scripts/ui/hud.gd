extends CanvasLayer
## HUD in the Metal Slug 2 pixel style (docs/art/ART_DIRECTION.md §10), laid out for the 640×360 base
## resolution with anchors and containers (integer-scaled to the window by the stretch settings).
##   Health 6,6,140,40 · Wanted 150,9,75,16 · Money 474,6,160,30 · Minimap 6,244,110,110 (+ zone 6,228,110,18)
##   Weapon 474,314,160,40 · Phone 580,120,50,86 · stock/clock/objective under the health panel,
##   vehicle panel above the weapon panel, prompt + controls legend stacked at the bottom centre (never overlap),
##   toasts at the top centre.
## Health and weapon slots read optional providers (a "Health" child on the player with hp/max_hp, and
## player.get_weapon_hud() -> {name, icon_frame, mag, mag_size, reserve, melee}); without them they show
## functional placeholders. All text goes through tr(); money through GameState.format_money().
## AUDIO: sfx_order_notify on notifications, ui_wkc_gain when money goes up, ui_wanted_up when wanted rises.

const ProductDB := preload("res://scripts/data/product_db.gd")
const WantedStars := preload("res://scripts/ui/wanted_stars.gd")
const SfxLibrary := preload("res://scripts/audio/sfx_library.gd")
const UiSkin := preload("res://scripts/art/ui_skin.gd")
const Minimap := preload("res://scripts/ui/minimap.gd")
const TOAST_TIME := 3.0
const MAX_TOASTS := 4
const KIND_COLORS := {
	"info": Color(1, 1, 1),
	"money": Color(0.55, 1, 0.55),
	"warning": Color(1, 0.78, 0.35),
	"police": Color(1, 0.45, 0.45),
}
const RECT_HEALTH := Rect2(6, 6, 140, 40)
const RECT_WANTED := Rect2(150, 9, 75, 16)
const RECT_MONEY := Rect2(474, 6, 160, 30)
const RECT_MINIMAP := Rect2(6, 244, 110, 110)
const RECT_ZONE := Rect2(6, 228, 110, 18)
const RECT_WEAPON := Rect2(474, 314, 160, 40)
const RECT_PHONE := Rect2(580, 120, 50, 86)
const RECT_INFO := Rect2(6, 50, 170, 0)
const RECT_VEHICLE := Rect2(474, 270, 160, 40)
const RECT_BOTTOM := Rect2(122, 0, 346, 0) # prompt + legend column, bottom-anchored
const RECT_TOASTS := Rect2(232, 6, 236, 0)


## 10-segment bar (10 HP per segment at 100 max HP).
class SegmentBar extends Control:
	var value: float = 100.0
	var max_value: float = 100.0
	var segments: int = 10
	var color_on := Color8(0xE2, 0x2E, 0x20)

	func set_values(v: float, m: float) -> void:
		if v != value or m != max_value:
			value = v
			max_value = m
			queue_redraw()

	func _draw() -> void:
		var w := floorf((size.x - (segments - 1)) / segments)
		var filled := value / maxf(max_value, 1.0) * segments
		for i in segments:
			var r := Rect2(i * (w + 1), 0, w, size.y)
			draw_rect(r, Color8(0x0E, 0x0A, 0x0C))
			var f := clampf(filled - i, 0.0, 1.0)
			if f > 0.0:
				draw_rect(Rect2(r.position + Vector2(1, 1), Vector2(maxf(1.0, (w - 2) * f), size.y - 2)), color_on)
				draw_rect(Rect2(r.position + Vector2(1, 1), Vector2(maxf(1.0, (w - 2) * f), 1)), color_on.lightened(0.4))


## One pip per round in the magazine.
class AmmoPips extends Control:
	var count: int = 0
	var capacity: int = 0

	func set_values(c: int, cap: int) -> void:
		if c != count or cap != capacity:
			count = c
			capacity = cap
			queue_redraw()

	func _draw() -> void:
		var step := 3.0 if capacity <= 30 else 2.0
		for i in mini(capacity, int(size.x / step)):
			var col := Color8(0xFF, 0xD4, 0x3A) if i < count else Color8(0x3A, 0x3F, 0x4A)
			draw_rect(Rect2(i * step, 0, step - 1.0, size.y), col)


var _money_label: Label
var _money_pop: Label
var _stock_label: Label
var _clock_label: Label
var _objective_label: Label
var _zone_label: Label
var _stars: WantedStars
var _heat_bar: ProgressBar
var _health_bar: SegmentBar
var _health_label: Label
var _weapon_icon: TextureRect
var _weapon_name: Label
var _ammo_label: Label
var _ammo_pips: AmmoPips
var _vehicle_panel: PanelContainer
var _vehicle_name_label: Label
var _speed_label: Label
var _hp_bar: ProgressBar
var _hp_fill: StyleBoxFlat
var _prompt_panel: PanelContainer
var _prompt_label: Label
var _legend_label: Label
var _toast_box: VBoxContainer
var _phone_panel: Control
var _phone_label: Label
var _minimap: Minimap
var _last_money: int = 0
var _last_wanted: int = 0
var _weapon_frame: int = -1


func _ready() -> void:
	layer = 5
	UiSkin.ensure_applied()
	var root := Control.new()
	root.name = "Root"
	root.set_anchors_preset(Control.PRESET_FULL_RECT)
	root.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(root)
	_build_health(root)
	_build_wanted(root)
	_build_money(root)
	_build_info(root)
	_build_minimap(root)
	_build_weapon(root)
	_build_vehicle_panel(root)
	_build_phone(root)
	_build_bottom(root)
	_build_toasts(root)
	GameState.money_changed.connect(_on_money_changed)
	GameState.inventory_changed.connect(_on_inventory_changed)
	GameState.wanted_level_changed.connect(_on_wanted_level_changed)
	GameState.notification_pushed.connect(_on_notification)
	GameState.interaction_prompt_changed.connect(_on_prompt_changed)
	GameState.vehicle_changed.connect(_on_vehicle_changed)
	_last_money = GameState.money
	_last_wanted = GameState.wanted_level
	_on_money_changed(GameState.money)
	_on_inventory_changed()
	_on_wanted_level_changed(GameState.wanted_level)
	_on_prompt_changed("")
	_on_vehicle_changed(GameState.active_vehicle)


# --- Construction ---------------------------------------------------------

## Control placed at a fixed rect of the 640×360 base, anchored to the nearest screen edges.
func _place(c: Control, r: Rect2, right: bool = false, bottom: bool = false) -> void:
	c.anchor_left = 1.0 if right else 0.0
	c.anchor_right = c.anchor_left
	c.anchor_top = 1.0 if bottom else 0.0
	c.anchor_bottom = c.anchor_top
	var base := Vector2(640.0 if right else 0.0, 360.0 if bottom else 0.0)
	c.offset_left = r.position.x - base.x
	c.offset_top = r.position.y - base.y
	c.offset_right = r.end.x - base.x
	c.offset_bottom = r.end.y - base.y
	c.mouse_filter = Control.MOUSE_FILTER_IGNORE


func _panel(variation: String = "") -> PanelContainer:
	var p := PanelContainer.new()
	if variation != "":
		p.theme_type_variation = variation
	p.mouse_filter = Control.MOUSE_FILTER_IGNORE
	return p


func _soft_panel(alpha: float = 0.55) -> PanelContainer:
	var p := _panel()
	var sb := StyleBoxFlat.new()
	sb.bg_color = Color(0.055, 0.04, 0.047, alpha)
	sb.set_content_margin_all(3)
	sb.border_color = Color(0, 0, 0, alpha)
	p.add_theme_stylebox_override("panel", sb)
	return p


func _label(text: String, variation: String = "", color: Color = Color(0, 0, 0, 0)) -> Label:
	var l := Label.new()
	l.text = text
	if variation != "":
		l.theme_type_variation = variation
	if color.a > 0.0:
		l.add_theme_color_override("font_color", color)
	l.mouse_filter = Control.MOUSE_FILTER_IGNORE
	return l


func _icon(tex: Texture2D, px: int) -> TextureRect:
	var t := TextureRect.new()
	t.texture = tex
	t.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	t.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	t.custom_minimum_size = Vector2(px, px)
	t.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	t.mouse_filter = Control.MOUSE_FILTER_IGNORE
	return t


func _build_health(root: Control) -> void:
	var panel := _panel()
	_place(panel, RECT_HEALTH)
	panel.name = "HealthPanel"
	root.add_child(panel)
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 4)
	panel.add_child(row)
	row.add_child(_icon(UiSkin.icon(UiSkin.HUD_ICONS_MS2, UiSkin.ICON_HEART), 16))
	var col := VBoxContainer.new()
	col.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	col.alignment = BoxContainer.ALIGNMENT_CENTER
	col.add_theme_constant_override("separation", 1)
	row.add_child(col)
	_health_bar = SegmentBar.new()
	_health_bar.custom_minimum_size = Vector2(0, 7)
	_health_bar.mouse_filter = Control.MOUSE_FILTER_IGNORE
	col.add_child(_health_bar)
	_health_label = _label("")
	col.add_child(_health_label)


func _build_wanted(root: Control) -> void:
	_stars = WantedStars.new()
	_place(_stars, RECT_WANTED)
	_stars.name = "WantedStars"
	root.add_child(_stars)
	_heat_bar = ProgressBar.new()
	_heat_bar.show_percentage = false
	_heat_bar.max_value = GameState.HEAT_MAX
	_place(_heat_bar, Rect2(RECT_WANTED.position.x + 1, RECT_WANTED.end.y + 2, RECT_WANTED.size.x - 2, 4))
	var fill := StyleBoxFlat.new()
	fill.bg_color = UiSkin.ORANGE
	_heat_bar.add_theme_stylebox_override("fill", fill)
	root.add_child(_heat_bar)


func _build_money(root: Control) -> void:
	var panel := _panel()
	_place(panel, RECT_MONEY, true)
	panel.name = "MoneyPanel"
	root.add_child(panel)
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 4)
	panel.add_child(row)
	var coin := UiSkin.load_tex("res://assets/art/ui/woke_coin_16.tres")
	row.add_child(_icon(coin if coin != null else UiSkin.icon(UiSkin.HUD_ICONS_MS2, UiSkin.ICON_COIN), 16))
	_money_label = _label("", "MoneyLabel")
	_money_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	_money_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	_money_label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_money_label.clip_text = true
	row.add_child(_money_label)
	_money_pop = _label("", "HUDPositive")
	_money_pop.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	_place(_money_pop, Rect2(RECT_MONEY.position.x, RECT_MONEY.end.y + 1, RECT_MONEY.size.x - 4, 12), true)
	_money_pop.modulate.a = 0.0
	root.add_child(_money_pop)


func _build_info(root: Control) -> void:
	var panel := _soft_panel(0.5)
	_place(panel, RECT_INFO)
	panel.name = "InfoPanel"
	root.add_child(panel)
	var box := VBoxContainer.new()
	box.add_theme_constant_override("separation", 2)
	panel.add_child(box)
	_stock_label = _label("")
	box.add_child(_stock_label)
	_clock_label = _label("", "HUDSmall")
	_clock_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_clock_label.custom_minimum_size = Vector2(RECT_INFO.size.x - 6, 0)
	box.add_child(_clock_label)
	_objective_label = _label(tr("HUD_OBJECTIVE") % GameState.format_money(GameState.DEBT_TARGET), "", Color(1, 0.85, 0.55))
	_objective_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_objective_label.custom_minimum_size = Vector2(RECT_INFO.size.x - 6, 0)
	box.add_child(_objective_label)


func _build_minimap(root: Control) -> void:
	var zone := _soft_panel(0.6)
	_place(zone, RECT_ZONE)
	root.add_child(zone)
	_zone_label = _label(tr(GameState.current_district), "HUDTitle")
	_zone_label.add_theme_font_override("font", UiSkin.text_font())
	_zone_label.add_theme_font_size_override("font_size", UiSkin.TEXT_SIZE)
	_zone_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_zone_label.clip_text = true
	zone.add_child(_zone_label)
	var frame := Panel.new()
	frame.name = "MinimapFrame"
	frame.add_theme_stylebox_override("panel", frame.get_theme_stylebox("panel", "PanelInset"))
	_place(frame, RECT_MINIMAP, false, true)
	root.add_child(frame)
	_minimap = Minimap.new()
	_minimap.name = "Minimap"
	_minimap.position = Vector2(8, 8)
	_minimap.size = Vector2(94, 94)
	frame.add_child(_minimap)


func _build_weapon(root: Control) -> void:
	var panel := _panel()
	_place(panel, RECT_WEAPON, true, true)
	panel.name = "WeaponPanel"
	root.add_child(panel)
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 4)
	panel.add_child(row)
	_weapon_icon = _icon(null, 32)
	row.add_child(_weapon_icon)
	var col := VBoxContainer.new()
	col.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	col.add_theme_constant_override("separation", 0)
	row.add_child(col)
	_weapon_name = _label("")
	_weapon_name.clip_text = true
	col.add_child(_weapon_name)
	var ammo_row := HBoxContainer.new()
	ammo_row.add_theme_constant_override("separation", 4)
	col.add_child(ammo_row)
	_ammo_label = _label("", "AmmoLabel")
	ammo_row.add_child(_ammo_label)
	_ammo_pips = AmmoPips.new()
	_ammo_pips.custom_minimum_size = Vector2(0, 5)
	_ammo_pips.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_ammo_pips.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	_ammo_pips.mouse_filter = Control.MOUSE_FILTER_IGNORE
	ammo_row.add_child(_ammo_pips)


func _build_vehicle_panel(root: Control) -> void:
	_vehicle_panel = _panel()
	_place(_vehicle_panel, RECT_VEHICLE, true, true)
	_vehicle_panel.name = "VehiclePanel"
	root.add_child(_vehicle_panel)
	var col := VBoxContainer.new()
	col.add_theme_constant_override("separation", 1)
	_vehicle_panel.add_child(col)
	var top := HBoxContainer.new()
	col.add_child(top)
	_vehicle_name_label = _label("", "HUDSmall")
	_vehicle_name_label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_vehicle_name_label.clip_text = true
	top.add_child(_vehicle_name_label)
	_speed_label = _label("", "AmmoLabel")
	top.add_child(_speed_label)
	_hp_bar = ProgressBar.new()
	_hp_bar.show_percentage = false
	_hp_bar.custom_minimum_size = Vector2(0, 5)
	_hp_fill = StyleBoxFlat.new()
	_hp_fill.bg_color = Color(0.35, 0.9, 0.35)
	_hp_bar.add_theme_stylebox_override("fill", _hp_fill)
	_hp_bar.mouse_filter = Control.MOUSE_FILTER_IGNORE
	col.add_child(_hp_bar)


func _build_phone(root: Control) -> void:
	# Placeholder phone slot (client messages will slide it in from the right).
	_phone_panel = _panel()
	_place(_phone_panel, RECT_PHONE, true)
	_phone_panel.name = "PhonePanel"
	root.add_child(_phone_panel)
	var lcd := PanelContainer.new()
	var sb := StyleBoxFlat.new()
	sb.bg_color = Color8(0x8C, 0xC0, 0x5A)
	sb.set_content_margin_all(1)
	lcd.add_theme_stylebox_override("panel", sb)
	lcd.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_phone_panel.add_child(lcd)
	_phone_label = _label(tr("HUD_PHONE_IDLE"), "PhoneLCD")
	_phone_label.autowrap_mode = TextServer.AUTOWRAP_ARBITRARY
	_phone_label.vertical_alignment = VERTICAL_ALIGNMENT_TOP
	lcd.add_child(_phone_label)
	_phone_panel.visible = false


## Slides the phone placeholder in with a short message (6 characters per line on the LCD).
func show_phone_message(text: String, seconds: float = 4.0) -> void:
	_phone_label.text = text
	_phone_panel.visible = true
	var target_left := RECT_PHONE.position.x - 640.0
	_phone_panel.offset_left = target_left + 60.0
	_phone_panel.offset_right = target_left + 60.0 + RECT_PHONE.size.x
	SfxLibrary.play_ui(self, SfxLibrary.UI_PHONE_VIBRATE, -4.0)
	var tw := _phone_panel.create_tween().set_parallel(true)
	tw.tween_property(_phone_panel, "offset_left", target_left, 0.2)
	tw.tween_property(_phone_panel, "offset_right", target_left + RECT_PHONE.size.x, 0.2)
	tw.chain().tween_interval(seconds)
	tw.chain().tween_callback(func() -> void: _phone_panel.visible = false)


func _build_bottom(root: Control) -> void:
	var col := VBoxContainer.new()
	col.name = "BottomCentre"
	col.alignment = BoxContainer.ALIGNMENT_END
	col.add_theme_constant_override("separation", 3)
	_place(col, Rect2(RECT_BOTTOM.position.x, 200, RECT_BOTTOM.size.x, 154), false, true)
	root.add_child(col)
	_prompt_panel = _panel()
	_prompt_panel.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	col.add_child(_prompt_panel)
	_prompt_label = _label("", "", Color(1, 0.95, 0.75))
	_prompt_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_prompt_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_prompt_label.custom_minimum_size = Vector2(0, 0)
	_prompt_panel.add_child(_prompt_label)
	_legend_label = _label(tr("HUD_LEGEND_MOVE") + "\n" + tr("HUD_LEGEND_ACTIONS"), "HUDSmall")
	_legend_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_legend_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_legend_label.modulate = Color(1, 1, 1, 0.8)
	col.add_child(_legend_label)


func _build_toasts(root: Control) -> void:
	_toast_box = VBoxContainer.new()
	_toast_box.name = "Toasts"
	_place(_toast_box, Rect2(RECT_TOASTS.position, Vector2(RECT_TOASTS.size.x, 120)))
	_toast_box.add_theme_constant_override("separation", 2)
	root.add_child(_toast_box)


# --- Updates --------------------------------------------------------------

func _process(_delta: float) -> void:
	var phase := tr("HUD_PHASE_NIGHT") if GameState.is_night() else tr("HUD_PHASE_DAY")
	_clock_label.text = tr("HUD_CLOCK") % [GameState.current_district, GameState.day_count, GameState.clock_string(), phase]
	_stars.set_blinking(GameState.is_cooling_down())
	_heat_bar.value = GameState.heat
	_update_health()
	_update_weapon()
	var vehicle := GameState.active_vehicle
	if vehicle != null and is_instance_valid(vehicle):
		_speed_label.text = tr("HUD_SPEED") % int(vehicle.call("get_speed_kmh"))
		var hp := float(vehicle.get("hp"))
		var max_hp := float(vehicle.get("max_hp"))
		_hp_bar.max_value = max_hp
		_hp_bar.value = hp
		var ratio := clampf(hp / max_hp, 0.0, 1.0)
		_hp_fill.bg_color = Color(0.9, 0.25, 0.2).lerp(Color(0.35, 0.9, 0.35), ratio)


func _player() -> Node:
	return get_tree().get_first_node_in_group("player")


func _update_health() -> void:
	var hp := 100.0
	var max_hp := 100.0
	var p := _player()
	var h: Node = p.get_node_or_null("Health") if p != null else null
	if h != null and h.get("hp") != null:
		hp = float(h.get("hp"))
		max_hp = float(h.get("max_hp"))
	_health_bar.set_values(hp, max_hp)
	_health_label.text = tr("HUD_HP") % [ceili(hp), int(max_hp)]


func _update_weapon() -> void:
	var p := _player()
	var info: Dictionary = {}
	if p != null and p.has_method("get_weapon_hud"):
		info = p.call("get_weapon_hud")
	var frame := int(info.get("icon_frame", 0))
	if frame != _weapon_frame:
		_weapon_frame = frame
		_weapon_icon.texture = UiSkin.icon(UiSkin.WEAPON_ICONS, frame)
	_weapon_name.text = str(info.get("name", tr("HUD_UNARMED")))
	if info.is_empty() or info.get("melee", false) == true:
		_ammo_label.text = "--"
		_ammo_pips.set_values(0, 0)
	else:
		_ammo_label.text = "%d/%d" % [int(info.get("mag", 0)), int(info.get("reserve", 0))]
		_ammo_pips.set_values(int(info.get("mag", 0)), int(info.get("mag_size", 0)))


func _on_money_changed(amount: int) -> void:
	_money_label.text = GameState.format_money(amount)
	var diff := amount - _last_money
	_last_money = amount
	if diff == 0 or not is_inside_tree():
		return
	if diff > 0:
		SfxLibrary.play_ui(self, SfxLibrary.UI_WKC_GAIN, -6.0)
	_money_pop.theme_type_variation = "HUDPositive" if diff > 0 else "HUDNegative"
	_money_pop.text = ("+%s" if diff > 0 else "-%s") % GameState.format_money(absi(diff))
	_money_pop.modulate.a = 1.0
	var tw := _money_pop.create_tween()
	tw.tween_interval(1.2)
	tw.tween_property(_money_pop, "modulate:a", 0.0, 0.5)


func _on_inventory_changed() -> void:
	var lines: Array[String] = [tr("HUD_BACKPACK") % [GameState.carried_total(), GameState.carry_capacity]]
	for id in ProductDB.enabled_products():
		lines.append("%s: %d" % [ProductDB.display_name(id), GameState.get_product(id)])
	_stock_label.text = "\n".join(lines)


func _on_wanted_level_changed(level: int) -> void:
	if level > _last_wanted and is_inside_tree():
		SfxLibrary.play_ui(self, SfxLibrary.UI_WANTED_UP, -3.0)
	_last_wanted = level
	_stars.set_level(level)


func _on_prompt_changed(text: String) -> void:
	_prompt_label.text = text
	# Autowrap needs a width: size the box to the text, capped to the bottom column.
	var longest := 0
	for line in text.split("\n"):
		longest = maxi(longest, line.length())
	_prompt_label.custom_minimum_size = Vector2(mini(longest * UiSkin.TEXT_CELL.x, int(RECT_BOTTOM.size.x) - 14), 0)
	_prompt_panel.visible = text != ""


func _on_vehicle_changed(vehicle: Node2D) -> void:
	_vehicle_panel.visible = vehicle != null
	if vehicle != null:
		_vehicle_name_label.text = str(vehicle.call("get_display_name"))


func _on_notification(text: String, kind: String) -> void:
	if kind != "money": # sales (kind "money") already play sfx_sale_cash
		SfxLibrary.play_ui(self, SfxLibrary.ORDER_NOTIFY, -4.0)
	var panel := _soft_panel(0.7)
	panel.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	var label := _label(text, "", KIND_COLORS.get(kind, Color.WHITE))
	label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	var width := mini(UiSkin.TEXT_CELL.x * text.length(), int(RECT_TOASTS.size.x) - 6)
	label.custom_minimum_size = Vector2(width, 0)
	panel.add_child(label)
	_toast_box.add_child(panel)
	while _toast_box.get_child_count() > MAX_TOASTS:
		var oldest := _toast_box.get_child(0)
		_toast_box.remove_child(oldest)
		oldest.queue_free()
	var tw := panel.create_tween()
	tw.tween_interval(TOAST_TIME)
	tw.tween_property(panel, "modulate:a", 0.0, 0.6)
	tw.tween_callback(panel.queue_free)


## Minimap cost for the debug overlay (ms in the last frame / smoothed).
func get_minimap_cost() -> Vector2:
	return Vector2(_minimap.last_cost_ms, _minimap.avg_cost_ms) if _minimap != null else Vector2.ZERO
