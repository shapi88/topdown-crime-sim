extends Camera2D
## Camera that follows the player or the active vehicle, with look-ahead in the movement direction,
## and screen shake on collisions. Zoom stays at 1 so 32 px art is shown 1:1 at the 640×360 base resolution
## (integer scaling); the speed zoom-out now lives on the minimap.

const FOLLOW_SPEED := 6.0
const ZOOM_SPEED := 2.5
const BASE_ZOOM := 1.0
const MIN_ZOOM := 1.0 # was 0.72: fractional zoom breaks the 1:1 pixel grid
const LOOKAHEAD := 0.3
const MAX_LOOKAHEAD := 180.0

var target: Node2D = null
var _player: Node2D = null
var _shake: float = 0.0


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


func _on_vehicle_changed(vehicle: Node2D) -> void:
	target = vehicle if vehicle != null else _player


func shake(amount: float) -> void:
	_shake = clampf(maxf(_shake, amount), 0.0, 10.0)


func _process(delta: float) -> void:
	if target == null or not is_instance_valid(target):
		return
	var desired := target.global_position
	var speed := 0.0
	var driving := target != _player
	if driving and target is CharacterBody2D:
		var vel := (target as CharacterBody2D).velocity
		speed = vel.length()
		desired += (vel * LOOKAHEAD).limit_length(MAX_LOOKAHEAD)
	global_position = global_position.lerp(desired, 1.0 - exp(-FOLLOW_SPEED * delta))
	var z := lerpf(BASE_ZOOM, MIN_ZOOM, clampf(speed / 500.0, 0.0, 1.0)) if driving else BASE_ZOOM
	zoom = zoom.lerp(Vector2(z, z), 1.0 - exp(-ZOOM_SPEED * delta))
	if _shake > 0.0:
		offset = Vector2(randf_range(-1.0, 1.0), randf_range(-1.0, 1.0)) * _shake
		_shake = move_toward(_shake, 0.0, 30.0 * delta)
	else:
		offset = Vector2.ZERO
