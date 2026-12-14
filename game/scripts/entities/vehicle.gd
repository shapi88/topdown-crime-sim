extends CharacterBody2D
## Vehicle with GTA 2-style arcade driving: acceleration, brake/reverse, speed-dependent steering,
## forward/lateral velocity decomposition with grip, handbrake drift, skid marks,
## bouncing collisions and damage. Only driven while occupied.
## ART: Sprite2D with res://assets/art/vehicles/car_sedan_player.tres (hframes 3: intact/damaged/critical) if use_sprite; procedural fallback.
## AUDIO: looping engine sfx_engine_loop.tres (Vehicles bus, only while occupied, pitch 0.8→2.2 by speed);
##        collision sfx_car_collision.tres (SFX bus) above the threshold, with pitch/volume variation.

const PIXELS_PER_METER := 16.0
const SKID_LATERAL_THRESHOLD := 95.0
const SKID_POINT_SPACING := 8.0
const SKID_MAX_POINTS := 48
const SKID_FADE_TIME := 5.0
const SKID_MAX_LINES := 160
const IMPACT_MIN_SPEED := 70.0
const RESET_COOLDOWN := 1.5
const MAP_SIZE := Vector2(2048, 1536)
const SfxLibrary := preload("res://scripts/audio/sfx_library.gd")
const ArtLibrary := preload("res://scripts/art/art_library.gd")
const ENGINE_PITCH_MIN := 0.8
const ENGINE_PITCH_MAX := 2.2
const ENGINE_SMOOTH := 5.0
const ENGINE_IDLE_DB := -9.0
const COLLISION_SFX_COOLDOWN := 0.18

## Translation key (or plain text) of the vehicle's display name; use get_display_name() to read it.
@export var vehicle_name: String = "VEHICLE_SEDAN_SUCATA"
@export var body_color: Color = Color(0.58, 0.22, 0.18)
@export var body_size: Vector2 = Vector2(56, 28)
@export var max_speed: float = 520.0
@export var max_reverse_speed: float = 170.0
@export var acceleration: float = 380.0
@export var brake_force: float = 950.0
@export var reverse_acceleration: float = 260.0
@export var rolling_resistance: float = 70.0
@export var air_drag: float = 0.35
@export var handbrake_decel: float = 240.0
@export var steer_speed: float = 3.1
@export var grip: float = 8.5
@export var drift_grip: float = 1.4
@export var max_hp: float = 100.0
@export var mass_factor: float = 1.0
@export var restitution: float = 0.35
@export var use_sprite: bool = true # the sedan uses the Art sprite; the van keeps the procedural visual
## Sprite sheet to use (empty = the player sedan). Columns are the 3 damage frames; rows are colour variants.
@export var sprite_path: String = ""
@export var sprite_vframes: int = 1
@export var sprite_row: int = 0

var hp: float = 100.0
var occupied: bool = false
var driver: Node2D = null

var _forward_speed: float = 0.0
var _lateral_speed: float = 0.0
var _braking: bool = false
var _skid_lines: Array = [null, null] # active Line2D skid marks (rear left/right wheel)
var _skid_container: Node2D = null
var _reset_timer: float = 0.0
var _smoke_timer: float = 0.0
var _body_poly: Polygon2D
var _brake_lights: Array[Polygon2D] = []
var _headlight_cone: Polygon2D
var _shape: RectangleShape2D
var _sprite: Sprite2D = null
var _engine: AudioStreamPlayer2D = null
var _collision_sfx: AudioStreamPlayer2D = null
var _collision_cooldown: float = 0.0
var _throttle_now: float = 0.0

# AI inputs (civilian traffic): read instead of the player's input while ai_controlled and not occupied.
var ai_controlled: bool = false
var ai_throttle: float = 0.0
var ai_brake: float = 0.0
var ai_steer: float = 0.0
var ai_handbrake: bool = false
var engine_pitch_min: float = ENGINE_PITCH_MIN
var engine_pitch_max: float = ENGINE_PITCH_MAX


func _ready() -> void:
	hp = max_hp
	_shape = RectangleShape2D.new()
	_shape.size = body_size
	($CollisionShape2D as CollisionShape2D).shape = _shape
	_build_visual()
	_update_damage_visual()
	_setup_audio()


func set_occupied(value: bool, new_driver: Node2D) -> void:
	var ai_driver := get_node_or_null("AIDriver")
	if value and ai_controlled and ai_driver != null:
		ai_driver.call("on_hijacked", new_driver) # carjacking: the civilian driver gets out
	occupied = value
	driver = new_driver
	if _engine != null:
		if occupied and not is_destroyed():
			_engine.pitch_scale = ENGINE_PITCH_MIN
			_engine.play()
		else:
			_engine.stop()


func get_speed_kmh() -> float:
	return absf(_forward_speed) / PIXELS_PER_METER * 3.6


func is_destroyed() -> bool:
	return hp <= 0.0


func _physics_process(delta: float) -> void:
	_reset_timer = maxf(_reset_timer - delta, 0.0)
	var throttle := 0.0
	var brake := 0.0
	var steer := 0.0
	var handbrake := false
	if occupied:
		throttle = Input.get_action_strength("accelerate")
		brake = Input.get_action_strength("brake")
		steer = Input.get_axis("move_left", "move_right")
		handbrake = Input.is_action_pressed("handbrake")
	elif ai_controlled:
		throttle = ai_throttle
		brake = ai_brake
		steer = ai_steer
		handbrake = ai_handbrake
	if is_destroyed():
		throttle = 0.0

	# Steering: none when stopped, maximum at medium speed, reduced at high speed.
	var fwd_speed := velocity.dot(Vector2.from_angle(rotation))
	var speed_ratio := clampf(absf(fwd_speed) / max_speed, 0.0, 1.0)
	var steer_factor := clampf(absf(fwd_speed) / 120.0, 0.0, 1.0) * lerpf(1.0, 0.55, speed_ratio)
	if handbrake:
		steer_factor *= 1.4
	var direction_sign := 1.0 if fwd_speed >= 0.0 else -1.0
	rotation += steer * steer_speed * steer_factor * direction_sign * delta

	# Decomposition in the new orientation.
	var forward := Vector2.from_angle(rotation)
	var right := Vector2(-forward.y, forward.x)
	fwd_speed = velocity.dot(forward)
	var lat_speed := velocity.dot(right)

	if throttle > 0.0:
		if fwd_speed < -5.0:
			fwd_speed += brake_force * throttle * delta
		else:
			fwd_speed += acceleration * throttle * delta
	if brake > 0.0:
		if fwd_speed > 5.0:
			fwd_speed -= brake_force * brake * delta
		else:
			fwd_speed -= reverse_acceleration * brake * delta
	if throttle <= 0.01 and brake <= 0.01:
		fwd_speed = move_toward(fwd_speed, 0.0, rolling_resistance * delta)
	fwd_speed -= fwd_speed * air_drag * delta
	if handbrake:
		fwd_speed = move_toward(fwd_speed, 0.0, handbrake_decel * delta)
	if not occupied and not ai_controlled:
		fwd_speed = move_toward(fwd_speed, 0.0, 400.0 * delta)
	fwd_speed = clampf(fwd_speed, -max_reverse_speed, max_speed)

	# Lateral grip: high normally, low with the handbrake (drift).
	var g := drift_grip if handbrake else grip
	if not occupied and not ai_controlled:
		g = grip * 1.5
	lat_speed = lerpf(lat_speed, 0.0, clampf(g * delta, 0.0, 1.0))

	_forward_speed = fwd_speed
	_lateral_speed = lat_speed
	_braking = (brake > 0.1 and fwd_speed > 5.0) or handbrake
	velocity = forward * fwd_speed + right * lat_speed
	var pre_velocity := velocity
	move_and_slide()
	_handle_collisions(pre_velocity)
	_update_skids(handbrake)
	_throttle_now = throttle
	_update_lights(delta)
	_update_audio(delta)


func _unhandled_input(event: InputEvent) -> void:
	if occupied and event.is_action_pressed("reset_vehicle"):
		reset_vehicle()
		get_viewport().set_input_as_handled()


# --- Collisions and damage ------------------------------------------------

func _handle_collisions(pre_velocity: Vector2) -> void:
	var count := get_slide_collision_count()
	if count == 0:
		return
	var strongest := 0.0
	var normal := Vector2.ZERO
	var other: Object = null
	for i in count:
		var col := get_slide_collision(i)
		var n := col.get_normal()
		var impact := -pre_velocity.dot(n)
		if impact > strongest:
			strongest = impact
			normal = n
			other = col.get_collider()
	if strongest < IMPACT_MIN_SPEED:
		return
	# Bounce: normal component reversed and damped, tangential component reduced.
	var tangent := pre_velocity - normal * pre_velocity.dot(normal)
	velocity = tangent * 0.7 + normal * strongest * restitution
	apply_damage((strongest - IMPACT_MIN_SPEED) * 0.09 / mass_factor)
	if other != null and other.has_method("receive_impact"):
		other.call("receive_impact", -normal * strongest * 0.6 * mass_factor)
	if occupied:
		get_tree().call_group("game_camera", "shake", strongest / 60.0)
	_play_collision_sfx(strongest)


func receive_impact(impulse: Vector2) -> void:
	velocity += impulse / mass_factor
	apply_damage(impulse.length() * 0.03 / mass_factor)


func apply_damage(amount: float) -> void:
	if amount <= 0.0 or hp <= 0.0:
		return
	hp = maxf(hp - amount, 0.0)
	_update_damage_visual()
	if hp <= 0.0 and occupied:
		GameState.push_notification(tr("NOTIF_VEHICLE_WRECKED") % get_display_name(), "warning")


## Translated display name of the vehicle.
func get_display_name() -> String:
	return tr(vehicle_name)


## Sets the health directly (used by SaveManager); updates the damage frame.
func set_health(value: float) -> void:
	hp = clampf(value, 0.0, max_hp)
	_update_damage_visual()


func repair_full() -> void:
	hp = max_hp
	_update_damage_visual()


## R: repositions the vehicle (gets it unstuck) on a nearby free spot, snapped to 90°.
func reset_vehicle() -> void:
	if _reset_timer > 0.0:
		return
	_reset_timer = RESET_COOLDOWN
	velocity = Vector2.ZERO
	_forward_speed = 0.0
	_lateral_speed = 0.0
	var snapped_rot := snappedf(rotation, PI / 2.0)
	var space := get_world_2d().direct_space_state
	var params := PhysicsShapeQueryParameters2D.new()
	params.shape = _shape
	params.collision_mask = 1 | 4 | 16
	params.exclude = [get_rid()]
	var candidates: Array[Vector2] = [Vector2.ZERO]
	for radius: float in [40.0, 80.0, 120.0]:
		for i in 8:
			candidates.append(Vector2.from_angle(TAU * float(i) / 8.0) * radius)
	for off in candidates:
		var p := global_position + off
		if p.x < 40.0 or p.y < 40.0 or p.x > MAP_SIZE.x - 40.0 or p.y > MAP_SIZE.y - 40.0:
			continue
		params.transform = Transform2D(snapped_rot, p)
		if space.intersect_shape(params, 1).is_empty():
			global_position = p
			rotation = snapped_rot
			GameState.push_notification(tr("NOTIF_VEHICLE_RESET"), "info")
			return
	GameState.push_notification(tr("NOTIF_VEHICLE_NO_RESET_SPACE"), "warning")


# --- Skid marks and smoke -------------------------------------------------

func _get_skid_container() -> Node2D:
	if _skid_container == null or not is_instance_valid(_skid_container):
		_skid_container = get_tree().get_first_node_in_group("skid_container") as Node2D
	return _skid_container


func _update_skids(handbrake: bool) -> void:
	var speed := velocity.length()
	var skidding := speed > 80.0 and (absf(_lateral_speed) > SKID_LATERAL_THRESHOLD or (handbrake and speed > 140.0) or (_braking and speed > 260.0))
	if not skidding:
		for i in 2:
			var old_line := _valid_line(i)
			if old_line != null:
				_fade_line(old_line)
			_skid_lines[i] = null
		return
	var container := _get_skid_container()
	if container == null:
		return
	var hx := body_size.x * 0.5 - 6.0
	var hy := body_size.y * 0.5 - 4.0
	var wheels: Array[Vector2] = [to_global(Vector2(-hx, -hy)), to_global(Vector2(-hx, hy))]
	for i in 2:
		var line := _valid_line(i)
		var point := container.to_local(wheels[i])
		if line == null or line.get_point_count() >= SKID_MAX_POINTS:
			var last := point
			if line != null:
				last = line.get_point_position(line.get_point_count() - 1)
				_fade_line(line)
			line = Line2D.new()
			line.width = 5.0
			line.default_color = Color(0.05, 0.05, 0.05, 0.55)
			line.joint_mode = Line2D.LINE_JOINT_ROUND
			line.add_point(last)
			container.add_child(line)
			_skid_lines[i] = line
			if container.get_child_count() > SKID_MAX_LINES:
				container.get_child(0).queue_free()
		if line.get_point_position(line.get_point_count() - 1).distance_to(point) >= SKID_POINT_SPACING:
			line.add_point(point)
	# AUDIO HOOK: skid loop (res://assets/audio/sfx/skid_loop.ogg)


func _valid_line(i: int) -> Line2D:
	var raw: Variant = _skid_lines[i]
	if raw == null or not is_instance_valid(raw):
		return null
	return raw as Line2D


func _fade_line(line: Line2D) -> void:
	if not is_instance_valid(line):
		return
	var tw := line.create_tween()
	tw.tween_interval(SKID_FADE_TIME * 0.5)
	tw.tween_property(line, "modulate:a", 0.0, SKID_FADE_TIME * 0.5)
	tw.tween_callback(line.queue_free)


func _spawn_smoke() -> void:
	var container := _get_skid_container()
	if container == null:
		return
	var puff := Polygon2D.new()
	puff.polygon = _circle_poly(6.0, 10)
	puff.color = Color(0.25, 0.25, 0.25, 0.6)
	puff.position = container.to_local(to_global(Vector2(body_size.x * 0.35, 0)))
	container.add_child(puff)
	var tw := puff.create_tween()
	tw.set_parallel(true)
	tw.tween_property(puff, "scale", Vector2(2.5, 2.5), 1.2)
	tw.tween_property(puff, "modulate:a", 0.0, 1.2)
	tw.tween_property(puff, "position", puff.position + Vector2(randf_range(-12, 12), -24), 1.2)
	tw.chain().tween_callback(puff.queue_free)


# --- Procedural visual ----------------------------------------------------

static func _circle_poly(radius: float, points: int) -> PackedVector2Array:
	var poly := PackedVector2Array()
	for i in points:
		var a := TAU * float(i) / float(points)
		poly.append(Vector2(cos(a), sin(a)) * radius)
	return poly


func _rect_poly(x0: float, y0: float, x1: float, y1: float) -> PackedVector2Array:
	return PackedVector2Array([Vector2(x0, y0), Vector2(x1, y0), Vector2(x1, y1), Vector2(x0, y1)])


func _build_visual() -> void:
	var v: Node2D = $Visual
	if use_sprite:
		var tex := ArtLibrary.load_texture(sprite_path if sprite_path != "" else ArtLibrary.SEDAN)
		if tex != null:
			_sprite = Sprite2D.new()
			_sprite.texture = tex
			_sprite.hframes = 3
			_sprite.vframes = maxi(sprite_vframes, 1)
			_sprite.frame = sprite_row * 3
			v.add_child(_sprite)
			return
	var hx := body_size.x * 0.5
	var hy := body_size.y * 0.5
	_headlight_cone = Polygon2D.new()
	_headlight_cone.polygon = PackedVector2Array([Vector2(hx, -hy + 3), Vector2(hx + 150, -hy - 40), Vector2(hx + 150, hy + 40), Vector2(hx, hy - 3)])
	_headlight_cone.color = Color(1, 0.95, 0.7, 0.16)
	_headlight_cone.visible = false
	v.add_child(_headlight_cone)
	var shadow := Polygon2D.new()
	shadow.polygon = _rect_poly(-hx, -hy, hx, hy)
	shadow.color = Color(0, 0, 0, 0.35)
	shadow.position = Vector2(3, 4)
	v.add_child(shadow)
	_body_poly = Polygon2D.new()
	_body_poly.polygon = PackedVector2Array([
		Vector2(-hx + 4, -hy), Vector2(hx - 6, -hy), Vector2(hx, -hy + 5), Vector2(hx, hy - 5),
		Vector2(hx - 6, hy), Vector2(-hx + 4, hy), Vector2(-hx, hy - 4), Vector2(-hx, -hy + 4),
	])
	v.add_child(_body_poly)
	var cabin := Polygon2D.new()
	cabin.polygon = _rect_poly(-hx * 0.4, -hy + 4, hx * 0.3, hy - 4)
	cabin.color = Color(0, 0, 0, 0.25)
	v.add_child(cabin)
	var windscreen := Polygon2D.new()
	windscreen.polygon = PackedVector2Array([Vector2(hx * 0.3, -hy + 4), Vector2(hx * 0.52, -hy + 6), Vector2(hx * 0.52, hy - 6), Vector2(hx * 0.3, hy - 4)])
	windscreen.color = Color(0.55, 0.75, 0.9, 0.9)
	v.add_child(windscreen)
	var rear_window := Polygon2D.new()
	rear_window.polygon = _rect_poly(-hx * 0.62, -hy + 6, -hx * 0.45, hy - 6)
	rear_window.color = Color(0.45, 0.6, 0.75, 0.9)
	v.add_child(rear_window)
	for sy: float in [-1.0, 1.0]:
		var head := Polygon2D.new()
		head.polygon = _rect_poly(hx - 4, sy * (hy - 3) - 3, hx, sy * (hy - 3) + 3)
		head.color = Color(1, 0.95, 0.65)
		v.add_child(head)
		var tail := Polygon2D.new()
		tail.polygon = _rect_poly(-hx, sy * (hy - 3) - 3, -hx + 3, sy * (hy - 3) + 3)
		tail.color = Color(0.5, 0.05, 0.05)
		v.add_child(tail)
		_brake_lights.append(tail)


func damage_frame() -> int:
	var ratio := clampf(hp / max_hp, 0.0, 1.0)
	if ratio > 0.6:
		return 0 # intact
	if ratio > 0.3:
		return 1 # damaged
	return 2 # critical


func _update_damage_visual() -> void:
	if _sprite != null:
		_sprite.frame = sprite_row * 3 + damage_frame()
		return
	if _body_poly == null:
		return
	var ratio := clampf(hp / max_hp, 0.0, 1.0)
	_body_poly.color = body_color.lerp(Color(0.16, 0.14, 0.13), (1.0 - ratio) * 0.8)


# --- Audio ----------------------------------------------------------------

func _setup_audio() -> void:
	_engine = SfxLibrary.make_player_2d(SfxLibrary.ENGINE_LOOP, SfxLibrary.BUS_VEHICLES)
	if _engine != null:
		_engine.volume_db = ENGINE_IDLE_DB
		add_child(_engine)
	_collision_sfx = SfxLibrary.make_player_2d(SfxLibrary.CAR_COLLISION, SfxLibrary.BUS_SFX)
	if _collision_sfx != null:
		add_child(_collision_sfx)


func _update_audio(delta: float) -> void:
	_collision_cooldown = maxf(_collision_cooldown - delta, 0.0)
	if _engine == null:
		return
	if occupied and is_destroyed() and _engine.playing:
		_engine.stop()
	if not _engine.playing:
		return
	var ratio := clampf(velocity.length() / max_speed, 0.0, 1.0)
	var target_pitch := lerpf(engine_pitch_min, engine_pitch_max, ratio)
	var k := clampf(ENGINE_SMOOTH * delta, 0.0, 1.0)
	_engine.pitch_scale = lerpf(_engine.pitch_scale, target_pitch, k)
	var target_db := ENGINE_IDLE_DB + 6.0 * maxf(_throttle_now, ratio * 0.6)
	_engine.volume_db = lerpf(_engine.volume_db, target_db, k)


# --- Traffic pool / AI audio -------------------------------------------------

## True if the player may get in: a moving civilian car cannot be carjacked.
func can_be_entered() -> bool:
	var ai_driver := get_node_or_null("AIDriver")
	if ai_controlled and ai_driver != null:
		return bool(ai_driver.call("can_be_hijacked"))
	return true


func is_ai_traffic() -> bool:
	return ai_controlled and get_node_or_null("AIDriver") != null


func pool_enable(pos: Vector2, angle: float) -> void:
	global_position = pos
	rotation = angle
	velocity = Vector2.from_angle(angle) * 120.0
	repair_full()
	visible = true
	collision_layer = 4
	collision_mask = 1 | 2 | 4 | 16
	process_mode = Node.PROCESS_MODE_INHERIT


func pool_disable() -> void:
	ai_controlled = false
	ai_throttle = 0.0
	ai_brake = 0.0
	ai_steer = 0.0
	set_ai_engine(false)
	visible = false
	collision_layer = 0
	collision_mask = 0
	velocity = Vector2.ZERO
	global_position = Vector2(-10000, -10000)
	process_mode = Node.PROCESS_MODE_DISABLED


## Engine loop for civilian cars (the spawner keeps at most 6 playing, nearest to the camera).
func set_ai_engine(on: bool) -> void:
	if _engine == null or occupied:
		return
	if on and not _engine.playing and not is_destroyed():
		engine_pitch_min = 0.7
		engine_pitch_max = 1.2
		_engine.max_distance = 600.0
		_engine.pitch_scale = 0.7
		_engine.play()
	elif not on and _engine.playing:
		_engine.stop()


func is_engine_playing() -> bool:
	return _engine != null and _engine.playing


## Back to the player's engine sound settings (after a carjacking).
func reset_engine_audio() -> void:
	engine_pitch_min = ENGINE_PITCH_MIN
	engine_pitch_max = ENGINE_PITCH_MAX
	if _engine != null:
		_engine.max_distance = SfxLibrary.MAX_DISTANCE


func _play_collision_sfx(impact_speed: float) -> void:
	if _collision_sfx == null or _collision_cooldown > 0.0:
		return
	_collision_cooldown = COLLISION_SFX_COOLDOWN
	var strength := clampf((impact_speed - IMPACT_MIN_SPEED) / 400.0, 0.0, 1.0)
	SfxLibrary.vary(_collision_sfx, lerpf(-10.0, 0.0, strength), 0.07, 2.0)
	_collision_sfx.play()


func _update_lights(delta: float) -> void:
	var brake_col := Color(1, 0.15, 0.1) if _braking else Color(0.5, 0.05, 0.05)
	for l in _brake_lights:
		l.color = brake_col
	if _headlight_cone != null:
		_headlight_cone.visible = GameState.is_night() and not is_destroyed()
	if hp < max_hp * 0.3:
		_smoke_timer -= delta
		if _smoke_timer <= 0.0:
			_smoke_timer = 0.12 if is_destroyed() else 0.3
			_spawn_smoke()
