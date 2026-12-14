extends Node2D
## Pooled projectiles without per-bullet nodes: fixed-size arrays advanced in _physics_process with a ray
## query from the previous to the new position (no tunnelling at 1400 px/s), drawn as short tracers in _draw().
## Collision mask: World (1) | Vehicles (4) | NPCs/police (16) | Pedestrians (32). The shooter is excluded.
## Hits are reported through the hit signal; the combat director applies damage.

signal hit(collider: Object, position: Vector2, damage: float, shooter: Node, weapon_id: String)

const POOL_SIZE := 96
const MASK := 1 | 4 | 16 | 32
const TRACER_LEN := 10.0

var _pos := PackedVector2Array()
var _vel := PackedVector2Array()
var _left := PackedFloat32Array() # remaining travel distance
var _dmg := PackedFloat32Array()
var _alive := PackedByteArray()
var _shooter: Array = []
var _weapon: PackedStringArray = []
var active_count: int = 0
var fired_total: int = 0
var dropped_total: int = 0 # shots refused because the pool was full


func _ready() -> void:
	z_index = 8
	_pos.resize(POOL_SIZE)
	_vel.resize(POOL_SIZE)
	_left.resize(POOL_SIZE)
	_dmg.resize(POOL_SIZE)
	_alive.resize(POOL_SIZE)
	_shooter.resize(POOL_SIZE)
	_weapon.resize(POOL_SIZE)


func fire(from: Vector2, direction: Vector2, speed: float, max_range: float, damage: float, shooter: Node, weapon_id: String) -> bool:
	for i in POOL_SIZE:
		if _alive[i] == 0:
			_alive[i] = 1
			_pos[i] = from
			_vel[i] = direction.normalized() * speed
			_left[i] = max_range
			_dmg[i] = damage
			_shooter[i] = shooter
			_weapon[i] = weapon_id
			active_count += 1
			fired_total += 1
			return true
	dropped_total += 1
	return false


func _release(i: int) -> void:
	if _alive[i] == 1:
		_alive[i] = 0
		_shooter[i] = null
		active_count -= 1


func clear() -> void:
	for i in POOL_SIZE:
		_release(i)


func _physics_process(delta: float) -> void:
	if active_count == 0:
		return
	var space := get_world_2d().direct_space_state
	for i in POOL_SIZE:
		if _alive[i] == 0:
			continue
		var step := _vel[i] * delta
		var dist := step.length()
		if dist > _left[i]:
			step = step * (_left[i] / maxf(dist, 0.001))
			dist = _left[i]
		var to := _pos[i] + step
		var q := PhysicsRayQueryParameters2D.create(_pos[i], to, MASK)
		q.collide_with_areas = false
		var shooter: Node = _shooter[i]
		if shooter is CollisionObject2D and is_instance_valid(shooter):
			q.exclude = [(shooter as CollisionObject2D).get_rid()]
		var res := space.intersect_ray(q)
		if not res.is_empty():
			hit.emit(res["collider"], res["position"], _dmg[i], shooter if is_instance_valid(shooter) else null, _weapon[i])
			_release(i)
			continue
		_pos[i] = to
		_left[i] -= dist
		if _left[i] <= 0.5:
			_release(i)
	queue_redraw()


func _draw() -> void:
	for i in POOL_SIZE:
		if _alive[i] == 1:
			var d := _vel[i].normalized()
			draw_line(_pos[i] - d * TRACER_LEN, _pos[i], Color(1, 0.9, 0.45), 2.0)
