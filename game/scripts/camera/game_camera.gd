extends Camera2D
## Camera that follows the player or the active vehicle, with a driving look-ahead in the direction of
## travel (0 when stopped, up to LOOKAHEAD_MAX px at top speed, smoothed), and screen shake on collisions.
## On foot there is no look-ahead. No speed zoom on the world camera (the minimap keeps its speed zoom).
##
## World scale (physical screen pixels per art pixel) is an integer chosen by the window height:
##   1x below 1080 px (720p, Steam Deck 1280x800), 2x from 1080 to 2159 px (1080p, 1440p), 3x from 2160 px.
## With k = integer stretch factor of the 640x360 UI, zoom = world_scale / k:
##   720p k=2 -> 0.5, 1080p k=3 -> 0.667, 1440p k=4 -> 0.5, Deck k=2 -> 0.5.
## The zoom is recomputed on the viewport size_changed signal. The final camera position (look-ahead and
## shake included) is rounded to whole world pixels.

const FOLLOW_SPEED := 6.0
const BASE_ZOOM := 1.0
const LOOKAHEAD_MAX := 120.0 # px ahead of the vehicle at its top speed
const LOOKAHEAD_DAMP := 3.0 # frame-rate-independent damping of the look-ahead offset
const TOP_SPEED_FALLBACK := 520.0
const UI_BASE := Vector2(640, 360)

var target: Node2D = null
var _player: Node2D = null
var _shake: float = 0.0
var lookahead := Vector2.ZERO # current smoothed look-ahead offset (tests / debug)
var _follow_pos := Vector2.ZERO # unrounded follow position (rounding only affects the displayed position)


func _ready() -> void:
	add_to_group("game_camera")
	limit_left = 0
	limit_top = 0
	limit_right = 2048
	limit_bottom = 1536
	position_smoothing_enabled = false
	make_current()
	GameState.vehicle_changed.connect(_on_vehicle_changed)
	_player = get_tree().get_first_node_in_group("player") as Node2D
	target = _player
	if target != null:
		global_position = target.global_position
		_follow_pos = global_position
	get_viewport().size_changed.connect(update_zoom)
	update_zoom()


## Integer UI stretch factor of the 640x360 base for a window size.
static func ui_scale(window: Vector2i) -> int:
	return maxi(1, int(floor(minf(float(window.x) / UI_BASE.x, float(window.y) / UI_BASE.y))))


## Integer world scale (screen pixels per art pixel) for a window height.
static func world_scale(window_height: int) -> int:
	if window_height >= 2160:
		return 3
	if window_height >= 1080:
		return 2
	return 1


static func zoom_for_window(window: Vector2i) -> float:
	return float(world_scale(window.y)) / float(ui_scale(window))


func update_zoom() -> void:
	var win := DisplayServer.window_get_size()
	if win.x <= 0 or win.y <= 0: # headless: no window, use the base viewport size
		win = Vector2i(get_viewport().get_visible_rect().size)
	var z := zoom_for_window(win)
	zoom = Vector2(z, z)


func _on_vehicle_changed(vehicle: Node2D) -> void:
	target = vehicle if vehicle != null else _player


func shake(amount: float) -> void:
	_shake = clampf(maxf(_shake, amount), 0.0, 10.0)


func _process(delta: float) -> void:
	if target == null or not is_instance_valid(target):
		return
	var desired := target.global_position
	var want := Vector2.ZERO
	var driving := target != _player
	if driving and target is CharacterBody2D:
		var vel := (target as CharacterBody2D).velocity
		var speed := vel.length()
		var top := float(target.get("max_speed")) if target.get("max_speed") != null else TOP_SPEED_FALLBACK
		if speed > 1.0:
			want = vel / speed * LOOKAHEAD_MAX * clampf(speed / maxf(top, 1.0), 0.0, 1.0)
	lookahead = lookahead.lerp(want, 1.0 - exp(-LOOKAHEAD_DAMP * delta)) # = 0 on foot
	desired += lookahead
	if _follow_pos.distance_squared_to(global_position) > 4.0:
		_follow_pos = global_position # moved externally (teleport, scene start)
	_follow_pos = _follow_pos.lerp(desired, 1.0 - exp(-FOLLOW_SPEED * delta))
	var shown := _follow_pos
	if _shake > 0.0:
		shown += Vector2(randf_range(-1.0, 1.0), randf_range(-1.0, 1.0)) * _shake
		_shake = move_toward(_shake, 0.0, 30.0 * delta)
	global_position = shown.round() # whole world pixels, look-ahead included
