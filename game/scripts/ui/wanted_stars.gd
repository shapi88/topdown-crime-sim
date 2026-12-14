extends Control
## Wanted stars: 5 slots in the 75×16 HUD rect (levels 0–3 today, 4–5 reserved). They blink during the cool-down.
## ART: star on/off icons (16×16) from res://assets/art/ui/hud_icons_ms2.tres via UiSkin (generated placeholder if missing).

const STAR_COUNT := 5
const STAR_SIZE := 15.0
const UiSkin := preload("res://scripts/art/ui_skin.gd")

var level: int = 0
var blinking: bool = false
var _time: float = 0.0
var _star_on: Texture2D = null
var _star_off: Texture2D = null


func _ready() -> void:
	_star_on = UiSkin.icon(UiSkin.HUD_ICONS_MS2, UiSkin.ICON_STAR_ON)
	_star_off = UiSkin.icon(UiSkin.HUD_ICONS_MS2, UiSkin.ICON_STAR_OFF)
	custom_minimum_size = Vector2(STAR_SIZE * STAR_COUNT, STAR_SIZE)
	mouse_filter = Control.MOUSE_FILTER_IGNORE


func set_level(value: int) -> void:
	level = clampi(value, 0, STAR_COUNT)
	queue_redraw()


func set_blinking(value: bool) -> void:
	if value != blinking:
		blinking = value
		queue_redraw()


func _process(delta: float) -> void:
	_time += delta
	if blinking:
		queue_redraw()


func _star_points(center: Vector2, outer: float, inner: float) -> PackedVector2Array:
	var pts := PackedVector2Array()
	for i in 10:
		var r := outer if i % 2 == 0 else inner
		var a := -PI / 2.0 + PI * float(i) / 5.0
		pts.append(center + Vector2(cos(a), sin(a)) * r)
	return pts


func _draw() -> void:
	if _star_on != null and _star_off != null:
		for i in STAR_COUNT:
			var rect := Rect2(Vector2(STAR_SIZE * i - 0.0, 0.0), Vector2(16.0, 16.0)) # 1 px overlap keeps 16 px icons at 1:1
			var filled := i < level
			var tex: Texture2D = _star_on if filled else _star_off
			var modulate := Color.WHITE
			if filled and blinking and fmod(_time, 0.6) < 0.3:
				modulate = Color(1.6, 1.6, 1.6, 0.7)
			draw_texture_rect(tex, rect, false, modulate)
		return
	for i in STAR_COUNT:
		var center := Vector2(STAR_SIZE * 0.5 + STAR_SIZE * i, STAR_SIZE * 0.5)
		var pts := _star_points(center, 14.0, 6.0)
		var filled := i < level
		var col := Color(1, 0.82, 0.2) if filled else Color(0.25, 0.25, 0.25, 0.8)
		if filled and blinking and fmod(_time, 0.6) < 0.3:
			col = Color(1, 1, 1, 0.9)
		draw_colored_polygon(pts, col)
		var outline := pts.duplicate()
		outline.append(pts[0])
		draw_polyline(outline, Color(0, 0, 0, 0.85), 2.0)
