extends Control
## Estrelas de procura (0–3), desenhadas proceduralmente. Piscam durante o arrefecimento.
## HOOK ARTE: substituir por TextureRect com res://assets/art/ui/estrela_procura.png

const STAR_COUNT := 3
const STAR_SIZE := 34.0

var level: int = 0
var blinking: bool = false
var _time: float = 0.0


func _ready() -> void:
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
