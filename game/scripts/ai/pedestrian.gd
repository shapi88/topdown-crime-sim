extends CharacterBody2D
## Civilian pedestrian (pooled by TrafficSpawner). Wanders between random sidewalk points with a
## NavigationAgent2D (navigation layer 1, avoidance on), flees from fast cars and gunfire-like threats,
## and is knocked down when a car hits it hard (heat goes up if the player was driving).
## ART: res://assets/art/sprites/npc_civilians.tres (4 variants × 4 walk frames) if present; procedural fallback.

const ArtLibrary := preload("res://scripts/art/art_library.gd")

enum State { INACTIVE, WALK, IDLE, FLEE, DOWN }

const WALK_SPEED := 55.0
const RUN_SPEED := 150.0
const FLEE_TIME := 3.5
const DOWN_TIME := 3.5
const THREAT_RADIUS := 150.0
const THREAT_MIN_SPEED := 60.0
const KNOCKDOWN_SPEED := 150.0 # px/s (~34 km/h) car speed for a knockdown
const HIT_PUSH_SPEED := 30.0
const KNOCKDOWN_HEAT := 3.0 # heat added when the player's car knocks someone down
const THREAT_CHECK_INTERVAL := 0.1
const REPATH_MIN := 6.0
const REPATH_MAX := 12.0
const WALK_FRAME_TIME := 0.18
const TINTS: Array[Color] = [Color(0.7, 0.25, 0.25), Color(0.25, 0.45, 0.7), Color(0.3, 0.6, 0.35), Color(0.75, 0.6, 0.2), Color(0.5, 0.3, 0.6), Color(0.35, 0.35, 0.38)]

signal knocked_down(by_player: bool)
signal reached_target

var state: int = State.INACTIVE
var spawner: Node = null
var variant: int = 0
var targets_reached: int = 0
var current_target: Vector2 = Vector2.INF

@onready var agent: NavigationAgent2D = $NavigationAgent2D
@onready var visual: Node2D = $Visual

var _timer: float = 0.0
var _repath_timer: float = 0.0
var _threat_timer: float = 0.0
var _flee_dir: Vector2 = Vector2.ZERO
var _waiting_path: bool = false
var _sprite: Sprite2D = null
var _body_poly: Polygon2D = null
var _anim: float = 0.0
var _last_hit_by: Node = null


func _ready() -> void:
	agent.velocity_computed.connect(_on_velocity_computed)
	_build_visual()
	deactivate()


# --- Pool -----------------------------------------------------------------

func activate(pos: Vector2, owner_spawner: Node) -> void:
	spawner = owner_spawner
	global_position = pos
	velocity = Vector2.ZERO
	visible = true
	collision_layer = 32 # Pedestrians
	collision_mask = 1 # World
	process_mode = Node.PROCESS_MODE_INHERIT
	agent.avoidance_enabled = true
	visual.rotation = randf() * TAU
	visual.modulate = Color.WHITE
	_set_variant(randi() % 4)
	_threat_timer = randf() * THREAT_CHECK_INTERVAL
	_start_idle(randf_range(0.2, 1.5))


func deactivate() -> void:
	state = State.INACTIVE
	visible = false
	collision_layer = 0
	collision_mask = 0
	velocity = Vector2.ZERO
	if agent != null:
		agent.avoidance_enabled = false
	_waiting_path = false
	process_mode = Node.PROCESS_MODE_DISABLED
	global_position = Vector2(-10000, -10000)


func is_active() -> bool:
	return state != State.INACTIVE


func uses_navigation() -> bool:
	return state == State.WALK


# --- Behaviour --------------------------------------------------------------

## Called by the spawner's per-frame path budget: actually sets the new navigation target.
func apply_new_target() -> void:
	_waiting_path = false
	if state != State.WALK:
		return
	if not current_target.is_finite():
		current_target = spawner.call("random_sidewalk_point", global_position) if spawner != null else global_position
	agent.target_position = current_target
	_repath_timer = randf_range(REPATH_MIN, REPATH_MAX)


func walk_to(target: Vector2) -> void:
	current_target = target
	state = State.WALK
	_request_path()


func _request_path() -> void:
	if _waiting_path:
		return
	_waiting_path = true
	if spawner != null:
		spawner.call("request_path", self)
	else:
		apply_new_target()


func _start_idle(t: float) -> void:
	state = State.IDLE
	_timer = t
	velocity = Vector2.ZERO


func flee_from(threat: Vector2, duration: float = FLEE_TIME) -> void:
	if state == State.DOWN or state == State.INACTIVE:
		return
	var away := global_position - threat
	_flee_dir = away.normalized() if away.length() > 1.0 else Vector2.from_angle(randf() * TAU)
	state = State.FLEE
	_timer = duration


func knock_down(push: Vector2, by_player: bool) -> void:
	if state == State.DOWN or state == State.INACTIVE:
		return
	state = State.DOWN
	_timer = DOWN_TIME
	velocity = push.limit_length(260.0)
	visual.modulate = Color(0.75, 0.6, 0.6)
	visual.rotation += PI * 0.5
	if by_player:
		GameState.add_heat(KNOCKDOWN_HEAT, tr("NOTIF_PEDESTRIAN_HIT"))
		GameState.push_notification(tr("NOTIF_PEDESTRIAN_HIT"), "police")
	knocked_down.emit(by_player)
	# AUDIO HOOK: impact / scream one-shot


func _physics_process(delta: float) -> void:
	if state == State.INACTIVE:
		return
	_check_vehicle_hits()
	_threat_timer -= delta
	if _threat_timer <= 0.0:
		_threat_timer = THREAT_CHECK_INTERVAL
		_check_threats()
	match state:
		State.IDLE:
			_timer -= delta
			if _timer <= 0.0:
				current_target = Vector2.INF
				state = State.WALK
				_request_path()
		State.WALK:
			_walk(delta)
		State.FLEE:
			_timer -= delta
			_move_direct(_flee_dir * RUN_SPEED, delta)
			if get_slide_collision_count() > 0:
				_flee_dir = _flee_dir.bounce(get_slide_collision(0).get_normal()).rotated(randf_range(-0.4, 0.4))
			if _timer <= 0.0:
				visual.modulate = Color.WHITE
				current_target = Vector2.INF
				state = State.WALK
				_request_path()
		State.DOWN:
			_timer -= delta
			velocity = velocity.move_toward(Vector2.ZERO, 600.0 * delta)
			move_and_slide()
			if _timer <= 0.0:
				visual.rotation -= PI * 0.5
				visual.modulate = Color.WHITE
				state = State.IDLE
				var threat := (_last_hit_by as Node2D).global_position if _last_hit_by is Node2D and is_instance_valid(_last_hit_by) else global_position + Vector2.from_angle(randf() * TAU)
				flee_from(threat)
	_animate(delta)


func _walk(delta: float) -> void:
	if _waiting_path:
		velocity = Vector2.ZERO
		return
	_repath_timer -= delta
	if _repath_timer <= 0.0:
		_request_path() # random repath interval: recovers from avoidance pushes without all agents repathing together
		return
	if agent.is_navigation_finished():
		targets_reached += 1
		reached_target.emit()
		_start_idle(randf_range(0.5, 3.0))
		return
	var next := agent.get_next_path_position()
	var desired := (next - global_position).normalized() * WALK_SPEED
	agent.set_velocity(desired) # -> _on_velocity_computed (avoidance)


func _on_velocity_computed(safe_velocity: Vector2) -> void:
	if state != State.WALK:
		return
	velocity = safe_velocity
	move_and_slide()
	if velocity.length() > 5.0:
		visual.rotation = lerp_angle(visual.rotation, velocity.angle(), 0.25)


func _move_direct(v: Vector2, _delta: float) -> void:
	velocity = v
	move_and_slide()
	if v.length() > 5.0:
		visual.rotation = lerp_angle(visual.rotation, v.angle(), 0.3)


func _vehicles() -> Array:
	if spawner != null:
		return spawner.get("vehicle_cache")
	return get_tree().get_nodes_in_group("vehicles")


func _check_vehicle_hits() -> void:
	for v: Node2D in _vehicles():
		if not is_instance_valid(v):
			continue
		var d2 := global_position.distance_squared_to(v.global_position)
		if d2 > 3600.0: # 60 px
			continue
		var size: Vector2 = v.get("body_size")
		var local := v.to_local(global_position)
		if absf(local.x) > size.x * 0.5 + 8.0 or absf(local.y) > size.y * 0.5 + 8.0:
			continue
		var vel: Vector2 = (v as CharacterBody2D).velocity
		var speed := vel.length()
		var by_player := bool(v.get("occupied"))
		if speed >= KNOCKDOWN_SPEED:
			_last_hit_by = v
			knock_down(vel * 0.6, by_player)
		elif speed >= HIT_PUSH_SPEED:
			global_position += (global_position - v.global_position).normalized() * 6.0
			flee_from(v.global_position)
		return


func _check_threats() -> void:
	if state == State.DOWN or state == State.FLEE:
		return
	for v: Node2D in _vehicles():
		if not is_instance_valid(v):
			continue
		var to_me := global_position - v.global_position
		if to_me.length_squared() > THREAT_RADIUS * THREAT_RADIUS:
			continue
		var vel: Vector2 = (v as CharacterBody2D).velocity
		if vel.length() < THREAT_MIN_SPEED:
			continue
		if vel.dot(to_me) > 0.0: # coming this way
			flee_from(v.global_position)
			return


# --- Visual -------------------------------------------------------------------

func _set_variant(v: int) -> void:
	variant = v
	if _sprite != null:
		_sprite.frame = variant * 4
	elif _body_poly != null:
		_body_poly.color = TINTS[randi() % TINTS.size()]


func _animate(delta: float) -> void:
	if _sprite == null:
		return
	if velocity.length() > 10.0 and state != State.DOWN:
		_anim += delta * (2.0 if state == State.FLEE else 1.0)
		_sprite.frame = variant * 4 + int(_anim / WALK_FRAME_TIME) % 4
	else:
		_sprite.frame = variant * 4


func _build_visual() -> void:
	var tex := ArtLibrary.load_texture(ArtLibrary.NPC_CIVILIANS)
	if tex != null:
		_sprite = Sprite2D.new()
		_sprite.texture = tex
		_sprite.hframes = 4
		_sprite.vframes = 4
		visual.add_child(_sprite)
		return
	var shadow := Polygon2D.new()
	shadow.polygon = _ellipse(9.0, 10.0, 12)
	shadow.color = Color(0, 0, 0, 0.3)
	shadow.position = Vector2(2, 2)
	visual.add_child(shadow)
	_body_poly = Polygon2D.new()
	_body_poly.polygon = _ellipse(7.0, 9.0, 12)
	visual.add_child(_body_poly)
	var head := Polygon2D.new()
	head.polygon = _ellipse(4.5, 4.5, 10)
	head.color = Color(0.85, 0.68, 0.52).darkened(randf() * 0.5)
	head.position = Vector2(1, 0)
	visual.add_child(head)


static func _ellipse(rx: float, ry: float, points: int) -> PackedVector2Array:
	var poly := PackedVector2Array()
	for i in points:
		var a := TAU * float(i) / float(points)
		poly.append(Vector2(cos(a) * rx, sin(a) * ry))
	return poly
