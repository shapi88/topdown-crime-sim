extends CanvasLayer
## Developer overlay (F3 / action "debug_overlay"), hidden by default. Not translated: dev tool only.
## Shows FPS, 1% low and max frame time over the last 5 s, process and physics time, and the traffic
## counters (pedestrians, cars, active NavigationAgent2D, path queue).

const WINDOW_SEC := 5.0
const REFRESH := 0.25

var _label: Label
var _frames: PackedFloat32Array = [] # frame times (ms) of the last WINDOW_SEC
var _times: PackedFloat64Array = [] # timestamps (s)
var _refresh: float = 0.0
var _last_usec: int = 0


func _ready() -> void:
	layer = 50
	process_mode = Node.PROCESS_MODE_ALWAYS
	visible = false
	if not InputMap.has_action("debug_overlay"):
		InputMap.add_action("debug_overlay")
		var ev := InputEventKey.new()
		ev.physical_keycode = KEY_F3
		InputMap.action_add_event("debug_overlay", ev)
	var panel := PanelContainer.new()
	var style := StyleBoxFlat.new()
	style.bg_color = Color(0, 0, 0, 0.7)
	style.set_content_margin_all(6)
	panel.add_theme_stylebox_override("panel", style)
	panel.position = Vector2(8, 200)
	panel.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(panel)
	_label = Label.new()
	_label.add_theme_font_size_override("font_size", 12)
	_label.add_theme_color_override("font_color", Color(0.7, 1, 0.7))
	panel.add_child(_label)
	_last_usec = Time.get_ticks_usec()


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("debug_overlay"):
		visible = not visible
		get_viewport().set_input_as_handled()


func _process(delta: float) -> void:
	var now_usec := Time.get_ticks_usec()
	var frame_ms := float(now_usec - _last_usec) / 1000.0
	_last_usec = now_usec
	var now := float(now_usec) / 1000000.0
	_frames.append(frame_ms)
	_times.append(now)
	while _times.size() > 0 and now - _times[0] > WINDOW_SEC:
		_times.remove_at(0)
		_frames.remove_at(0)
	if not visible:
		return
	_refresh -= delta
	if _refresh > 0.0:
		return
	_refresh = REFRESH
	var s := frame_stats(_frames)
	var text := "FPS %d   1%% low %.0f   max %.1f ms (last 5 s)\n" % [Engine.get_frames_per_second(), s["low1"], s["max_ms"]]
	text += "process %.2f ms   physics %.2f ms\n" % [Performance.get_monitor(Performance.TIME_PROCESS) * 1000.0, Performance.get_monitor(Performance.TIME_PHYSICS_PROCESS) * 1000.0]
	var spawner := get_tree().get_first_node_in_group("traffic_spawner")
	if spawner != null:
		var st: Dictionary = spawner.call("get_stats")
		text += "peds %d   cars %d   nav agents %d   path queue %d (%d/frame)   engines %d" % [st["pedestrians"], st["cars"], st["nav_agents"], st["path_queue"], st["path_requests"], st["engines"]]
	var hud := get_tree().current_scene.get_node_or_null("HUD") if get_tree().current_scene != null else null
	if hud != null and hud.has_method("get_minimap_cost"): # HUD minimap (ui branch), budget 1 ms
		var mc: Vector2 = hud.call("get_minimap_cost")
		text += "\nminimap %.2f ms (avg %.2f)" % [mc.x, mc.y]
	_label.text = text


## avg / 1% low (FPS of the 99th percentile frame time) / max frame time, from frame times in ms.
static func frame_stats(frames: PackedFloat32Array) -> Dictionary:
	if frames.is_empty():
		return {"avg_ms": 0.0, "avg_fps": 0.0, "low1": 0.0, "max_ms": 0.0}
	var sorted := frames.duplicate()
	sorted.sort()
	var total := 0.0
	for f in sorted:
		total += f
	var avg := total / sorted.size()
	var p99 := sorted[clampi(int(ceil(sorted.size() * 0.99)) - 1, 0, sorted.size() - 1)]
	return {"avg_ms": avg, "avg_fps": 1000.0 / maxf(avg, 0.001), "low1": 1000.0 / maxf(p99, 0.001), "max_ms": sorted[sorted.size() - 1], "p99_ms": p99}
