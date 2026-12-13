extends Node
## AI driver of a civilian car (child "AIDriver" of a vehicle.gd body). It does not move the car itself:
## it writes throttle / brake / steer into the vehicle's ai_* inputs, so civilian cars use exactly the
## same arcade physics, collisions and damage frames as the player's cars.
## Follows routes on the lane graph (AStar2D), slows down / stops for obstacles seen by the FrontCast
## ShapeCast2D, yields at junctions and the roundabout (junction reservations in TrafficSpawner)
## and honks at a player who blocks it for more than 2 s.
## When the player carjacks the car, the driver gets out and flees as a pedestrian (heat +HIJACK_HEAT).

signal honked

const CRUISE_ROAD := 200.0 # px/s (~45 km/h)
const CRUISE_AVENUE := 240.0
const TURN_SPEED := 105.0
const REACH_DIST := 26.0
const REACH_DIST_TURN := 36.0 # turn corners: start turning about one turning radius (~39 px) before the corner
const JUNCTION_LOOK := 72.0
const HONK_DELAY := 2.0
const HONK_COOLDOWN := 4.0
const STUCK_TIME := 3.0
const REVERSE_TIME := 1.1
const HIJACK_HEAT := 8.0
const HIJACK_MAX_SPEED := 40.0 # px/s: the car must be (almost) stopped to be carjacked
const BYPASS_AFTER := 2.5 # s blocked by a parked car / wall before driving around it
const BYPASS_AFTER_PLAYER := 6.0 # s blocked by the player on foot before driving around them
const BYPASS_TIME := 2.4
const BYPASS_OFFSET := 50.0 # px to the left: the opposite lane
const LaneGraph := preload("res://scripts/ai/lane_graph.gd")

var car: CharacterBody2D
var spawner: Node = null
var graph: RefCounted = null
var active: bool = false
var path_ids: PackedInt64Array = []
var path_idx: int = 0
var granted_junction: int = -1
var waiting_junction: bool = false
var blocked: bool = false
var hold: bool = false # tests: keep the car stopped
var stuck_time: float = 0.0 # time without progress (reported by tests)
var max_stuck_time: float = 0.0
var honk_count: int = 0
const SfxLibrary := preload("res://scripts/audio/sfx_library.gd")
var horn_pitch: float = 1.0 # picked once per spawn (±8 %)
var _horn: AudioStreamPlayer2D = null
static var _horn_players: Array[AudioStreamPlayer2D] = [] # every NPC horn, to cap simultaneous horns
const MAX_HORNS := 2

var _cast: ShapeCast2D
var _block_timer: float = 0.0
var _honk_cooldown: float = 0.0
var _reverse_timer: float = 0.0
var _no_progress: float = 0.0
var _static_block: float = 0.0
var _bypass_timer: float = 0.0
var _head_on: float = 0.0
var _relaxed_bypass: bool = false


func _ready() -> void:
	car = get_parent() as CharacterBody2D
	_cast = car.get_node_or_null("FrontCast") as ShapeCast2D


func activate(owner_spawner: Node, lane_graph: RefCounted, start_node: int) -> bool:
	spawner = owner_spawner
	graph = lane_graph
	horn_pitch = randf_range(0.92, 1.08)
	path_ids = graph.call("random_route", start_node)
	if path_ids.is_empty():
		return false
	path_idx = 0
	granted_junction = -1
	waiting_junction = false
	stuck_time = 0.0
	max_stuck_time = 0.0
	_no_progress = 0.0
	_reverse_timer = 0.0
	hold = false
	active = true
	car.set("ai_controlled", true)
	if _cast != null:
		_cast.enabled = true
	return true


func deactivate() -> void:
	active = false
	_release_junction()
	if _cast != null:
		_cast.enabled = false
	_set_inputs(0.0, 0.0, 0.0, false)
	if _horn != null:
		_horn.stop()


func _physics_process(delta: float) -> void:
	if not active or car == null:
		return
	if bool(car.call("is_destroyed")):
		deactivate()
		return
	_honk_cooldown = maxf(_honk_cooldown - delta, 0.0)
	var pos := car.global_position
	var forward := Vector2.from_angle(car.rotation)
	var speed := car.velocity.dot(forward)
	# Advance along the route.
	while path_idx < path_ids.size() and pos.distance_to(graph.call("node_position", path_ids[path_idx])) < _reach_for(path_idx):
		_on_node_reached(int(path_ids[path_idx]))
		path_idx += 1
	if path_idx >= path_ids.size():
		var last := int(path_ids[path_ids.size() - 1])
		_release_junction()
		path_ids = graph.call("random_route", last)
		path_idx = 0
		if path_ids.is_empty():
			deactivate()
			if spawner != null:
				spawner.call("recycle_car", car)
			return
	var target: Vector2 = graph.call("node_position", path_ids[path_idx])
	# Look a little further ahead when close to the current point (smoother lines).
	if path_idx + 1 < path_ids.size() and pos.distance_to(target) < 48.0 and not _turn_at(path_idx):
		target = target.lerp(graph.call("node_position", path_ids[path_idx + 1]), 0.35)
	if _bypass_timer > 0.0:
		_bypass_timer -= delta
		# Drive around a parked obstacle through the opposite lane (to the left in right-hand traffic).
		var lane_dir := (target - pos).normalized()
		target += Vector2(lane_dir.y, -lane_dir.x) * BYPASS_OFFSET
	var to_t := target - pos
	var ang := wrapf(to_t.angle() - car.rotation, -PI, PI)
	var steer := clampf(ang * 2.6, -1.0, 1.0)
	var on_avenue := _on_avenue(pos)
	var desired := CRUISE_AVENUE if on_avenue else CRUISE_ROAD
	if absf(ang) > 0.45:
		desired = minf(desired, TURN_SPEED)
	if _next_turn_sharp():
		desired = minf(desired, 150.0)
	# Junction / roundabout yielding.
	waiting_junction = false
	var nid := int(path_ids[path_idx])
	var kinds: PackedInt32Array = graph.get("kinds")
	if kinds[nid] == LaneGraph.Kind.ENTRY and granted_junction == -1:
		var d := pos.distance_to(graph.call("node_position", nid))
		if d < JUNCTION_LOOK:
			var jid: int = (graph.get("node_junction") as PackedInt32Array)[nid]
			if spawner != null and not bool(spawner.call("junction_request", jid, car, nid)):
				waiting_junction = true
				desired = minf(desired, maxf((d - 18.0) * 3.0, 0.0))
			else:
				granted_junction = jid
	# Obstacles ahead.
	blocked = false
	if _cast != null:
		_cast.target_position = Vector2(26.0 + maxf(speed, 0.0) * 0.55, 0.0)
		if _cast.is_colliding():
			var free := _cast.target_position.x * _cast.get_closest_collision_safe_fraction()
			var stop_speed := maxf((free - 8.0) * 2.4, 0.0)
			if stop_speed < desired:
				desired = stop_speed
				blocked = true
			var collider := _cast.get_collider(0)
			_update_honk(delta, collider)
			_update_bypass(delta, collider)
			if _bypass_timer > 0.0:
				desired = maxf(desired, 70.0) # creep past it
		else:
			_block_timer = 0.0
			_static_block = 0.0
	if hold:
		desired = 0.0
	# Speed control -> inputs.
	var throttle := 0.0
	var brake := 0.0
	var handbrake := false
	if _reverse_timer > 0.0:
		_reverse_timer -= delta
		_set_inputs(0.0, 1.0, -steer, false) # brake at standstill = reverse
		return
	if desired < 4.0:
		if speed > 8.0:
			brake = 1.0
		else:
			handbrake = true # hold still (brake at standstill would reverse)
	elif speed < desired - 8.0:
		throttle = clampf((desired - speed) / 70.0, 0.3, 1.0)
	elif speed > desired + 12.0:
		brake = clampf((speed - desired) / 110.0, 0.15, 1.0)
	else:
		throttle = 0.2
	_set_inputs(throttle, brake, steer, handbrake)
	_update_stuck(delta, speed, desired)


## True if the route turns at node i (the next leg has a different direction).
func _turn_at(i: int) -> bool:
	if i + 1 >= path_ids.size():
		return false
	var kinds: PackedInt32Array = graph.get("kinds")
	if kinds[int(path_ids[i])] != LaneGraph.Kind.MID:
		return false
	var a: Vector2 = graph.call("node_position", path_ids[i])
	var b: Vector2 = graph.call("node_position", path_ids[i + 1])
	var prev: Vector2 = car.global_position if i == 0 else graph.call("node_position", path_ids[i - 1])
	return (a - prev).normalized().dot((b - a).normalized()) < 0.9


func _reach_for(i: int) -> float:
	return REACH_DIST_TURN if _turn_at(i) else REACH_DIST


func _set_inputs(throttle: float, brake: float, steer: float, handbrake: bool) -> void:
	car.set("ai_throttle", throttle)
	car.set("ai_brake", brake)
	car.set("ai_steer", steer)
	car.set("ai_handbrake", handbrake)


func _on_node_reached(id: int) -> void:
	var kinds: PackedInt32Array = graph.get("kinds")
	if kinds[id] == LaneGraph.Kind.EXIT:
		_release_junction()


func _release_junction() -> void:
	if granted_junction != -1 and spawner != null:
		spawner.call("junction_leave", granted_junction, car)
	granted_junction = -1


func _next_turn_sharp() -> bool:
	if path_idx + 1 >= path_ids.size():
		return false
	var dirs: PackedVector2Array = graph.get("node_dir")
	var a := dirs[int(path_ids[path_idx])]
	var b := dirs[int(path_ids[path_idx + 1])]
	return a.dot(b) < 0.5 and car.global_position.distance_to(graph.call("node_position", path_ids[path_idx])) < 90.0


func _on_avenue(pos: Vector2) -> bool:
	# Avenues are 4 tiles wide: Quay Avenue (rows 36–39), Central Avenue (cols 24–27), Station Avenue (cols 56–59).
	var tx := floori(pos.x / 32.0)
	var ty := floori(pos.y / 32.0)
	return (ty >= 36 and ty < 40) or (tx >= 24 and tx < 28) or (tx >= 56 and tx < 60)


func _update_honk(delta: float, collider: Object) -> void:
	var is_player: bool = collider != null and (collider is Node) and ((collider as Node).is_in_group("player") or (collider as Node).get("occupied") == true)
	if not is_player or car.velocity.length() > 20.0:
		_block_timer = 0.0
		return
	_block_timer += delta
	if _block_timer >= HONK_DELAY and _honk_cooldown <= 0.0:
		_honk_cooldown = HONK_COOLDOWN
		honk_count += 1
		honked.emit()
		play_horn()


## Plays the horn (silent when sfx_car_horn is missing); at most MAX_HORNS sound at once across all traffic.
func play_horn() -> bool:
	if active_horns() >= MAX_HORNS:
		return false
	if _horn == null:
		_horn = SfxLibrary.make_player_2d(SfxLibrary.SFX_CAR_HORN, SfxLibrary.BUS_VEHICLES)
		if _horn == null:
			return false
		_horn.max_distance = SfxLibrary.HORN_MAX_DISTANCE
		car.add_child(_horn)
		_horn_players.append(_horn)
	_horn.pitch_scale = horn_pitch
	_horn.play()
	return true


static func active_horns() -> int:
	var n := 0
	for i in range(_horn_players.size() - 1, -1, -1):
		var p := _horn_players[i]
		if not is_instance_valid(p):
			_horn_players.remove_at(i)
		elif p.playing:
			n += 1
	return n


func _exit_tree() -> void:
	if _horn != null:
		_horn.stop()
		_horn_players.erase(_horn)


## Parked cars (the player's, wrecks) or walls in the lane: after a while, go around them.
## Another AI car is never bypassed directly (it may be queuing at a junction); queues resolve on their own.
func _update_bypass(delta: float, collider: Object) -> void:
	if waiting_junction or _bypass_timer > 0.0 or car.velocity.length() > 25.0:
		_static_block = 0.0
		_head_on = 0.0
		return
	var limit := BYPASS_AFTER
	if collider is Node:
		var n := collider as Node
		if n.is_in_group("ai_traffic") and n.get("ai_controlled") == true:
			_static_block = 0.0
			# Head-on stand-off (after a bypass or a crash): the car with the lower instance id backs off.
			var other_fwd := Vector2.from_angle((n as Node2D).rotation)
			if other_fwd.dot(Vector2.from_angle(car.rotation)) < -0.6:
				_head_on += delta
				if _head_on > 1.2 and car.get_instance_id() < n.get_instance_id():
					_head_on = 0.0
					_reverse_timer = REVERSE_TIME
			else:
				_head_on = 0.0
				# Gridlock breaker (circular waits inside a junction): if the blocker is itself stuck and not
				# simply queuing at a junction, the car with the lower instance id backs off.
				var od: Node = n.get_node_or_null("AIDriver")
				# A car queuing at a junction entry whose nose blocks a car that already holds that junction backs off.
				if od != null and stuck_time > 3.0 and granted_junction != -1 and od.get("waiting_junction") == true:
					od.call("back_off")
				if od != null and stuck_time > 6.0 and float(od.get("stuck_time")) > 6.0 and od.get("waiting_junction") == false and car.get_instance_id() < n.get_instance_id():
					stuck_time = 0.0
					_reverse_timer = REVERSE_TIME
			return
		if n.is_in_group("player") or n.is_in_group("pedestrians"):
			limit = BYPASS_AFTER_PLAYER
		elif n is CharacterBody2D and (n as CharacterBody2D).velocity.length() > 20.0:
			_static_block = 0.0
			return
	_static_block += delta
	if _static_block >= limit and _bypass_clear(_relaxed_bypass):
		_static_block = 0.0
		_relaxed_bypass = false
		_bypass_timer = BYPASS_TIME
	elif _static_block >= limit * 2.0:
		# Still boxed in (e.g. a car parked at a junction mouth): back off, then retry with relaxed checks.
		_static_block = 0.0
		_relaxed_bypass = true
		_reverse_timer = REVERSE_TIME


## The opposite lane must be road (not near a junction) and free of vehicles for ~180 px ahead.
func _bypass_clear(relaxed: bool = false) -> bool:
	var fwd := Vector2.from_angle(car.rotation)
	var left := Vector2(fwd.y, -fwd.x)
	var kinds: PackedInt32Array = graph.get("kinds")
	var nid := int(path_ids[path_idx]) if path_idx < path_ids.size() else -1
	if not relaxed:
		if nid >= 0 and kinds[nid] != LaneGraph.Kind.ENTRY:
			return false # inside a junction or the roundabout
		if nid >= 0 and car.global_position.distance_to(graph.call("node_position", nid)) < 110.0:
			return false # too close to the junction
	for k in (2 if relaxed else 4):
		var p := car.global_position + left * BYPASS_OFFSET + fwd * (40.0 + 50.0 * k)
		if not bool(graph.call("is_on_road", p, 0.0 if relaxed else -10.0)):
			return false
	if spawner != null:
		for v: Node2D in spawner.get("vehicle_cache"):
			if v == car:
				continue
			var rel := v.global_position - car.global_position
			var ahead := rel.dot(fwd)
			var side := rel.dot(left)
			if ahead > 0.0 and ahead < 260.0 and side > 20.0 and side < 80.0:
				return false
	return true


func _update_stuck(delta: float, speed: float, desired: float) -> void:
	if absf(speed) > 12.0:
		_no_progress = 0.0
		stuck_time = 0.0
		return
	stuck_time += delta
	max_stuck_time = maxf(max_stuck_time, stuck_time)
	if desired > 40.0 and not waiting_junction and not blocked and _bypass_timer <= 0.0:
		_no_progress += delta
		if _no_progress > STUCK_TIME:
			_no_progress = 0.0
			_reverse_timer = REVERSE_TIME # back off and try again (e.g. nose against a wall after a crash)
	if stuck_time > 20.0 and spawner != null:
		spawner.call("report_stuck", car)


## The player took the car (called by vehicle.gd set_occupied). The driver gets out and flees.
func on_hijacked(by: Node2D) -> void:
	deactivate()
	car.set("ai_controlled", false)
	car.remove_from_group("ai_traffic")
	car.add_to_group("hijacked")
	if car.has_method("reset_engine_audio"):
		car.call("reset_engine_audio")
	var side := Vector2.from_angle(car.rotation + PI * 0.5) * (float((car.get("body_size") as Vector2).y) * 0.5 + 14.0)
	if spawner != null:
		spawner.call("spawn_fleeing_driver", car.global_position - side, by.global_position if by != null else car.global_position)
	GameState.add_heat(HIJACK_HEAT, tr("NOTIF_HIJACK"))
	GameState.push_notification(tr("NOTIF_HIJACK"), "police")


func can_be_hijacked() -> bool:
	return car.velocity.length() <= HIJACK_MAX_SPEED


## Reverse briefly (used by a junction holder to clear a car whose nose sticks into its path).
func back_off() -> void:
	if _reverse_timer <= 0.0:
		_reverse_timer = REVERSE_TIME
		stuck_time = 0.0
