extends CharacterBody2D
## Vasco Mendes — 8-direction on-foot movement, interaction (E) and enter/exit vehicles (F).
## ART: Sprite2D with res://assets/art/sprites/player_topdown.tres (4 frames of 32×32, facing +X); procedural fallback.
## AUDIO HOOK: footsteps at res://assets/audio/sfx/footstep_*.wav

const WALK_SPEED := 190.0
const ACCELERATION := 1500.0
const FRICTION := 1800.0
const MAP_SIZE := Vector2(2048, 1536)
const LAYER_PLAYER := 2
const MASK_ON_FOOT := 1 | 4 | 16 # World + Vehicles + NPCs_Police
const ArtLibrary := preload("res://scripts/art/art_library.gd")
const WALK_FRAME_TIME := 0.16

@onready var visual: Node2D = $Visual
@onready var detector: Area2D = $Detector

var current_vehicle: CharacterBody2D = null
var facing_angle: float = 0.0
var _probe_shape := CircleShape2D.new()
var _sprite: Sprite2D = null
var _anim_time: float = 0.0


func _ready() -> void:
	_probe_shape.radius = 11.0
	_build_visual()
	_setup_combat()


func is_in_vehicle() -> bool:
	return current_vehicle != null


func _physics_process(delta: float) -> void:
	if current_vehicle != null:
		global_position = current_vehicle.global_position
		_update_prompt()
		return
	var input := Input.get_vector("move_left", "move_right", "move_up", "move_down")
	if input.length() > 0.15:
		var ang := snappedf(input.angle(), PI / 4.0)
		var target := Vector2.from_angle(ang) * WALK_SPEED * clampf(input.length(), 0.0, 1.0)
		velocity = velocity.move_toward(target, ACCELERATION * delta)
		facing_angle = ang
	else:
		velocity = velocity.move_toward(Vector2.ZERO, FRICTION * delta)
	move_and_slide()
	visual.rotation = lerp_angle(visual.rotation, facing_angle, clampf(14.0 * delta, 0.0, 1.0))
	_animate_sprite(delta)
	_update_prompt()


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("enter_exit_vehicle"):
		if current_vehicle != null:
			_try_exit_vehicle()
		else:
			_try_enter_vehicle()
		get_viewport().set_input_as_handled()
	elif event.is_action_pressed("interact"):
		if current_vehicle != null:
			GameState.push_notification(tr("NOTIF_EXIT_TO_INTERACT"), "info")
		else:
			var target := _nearest_interactable()
			if target != null:
				target.call("interact", self)
		get_viewport().set_input_as_handled()


# --- Detection ------------------------------------------------------------

func _nearest_interactable() -> Area2D:
	var best: Area2D = null
	var best_d := INF
	for area in detector.get_overlapping_areas():
		if not area.has_method("get_prompt"):
			continue
		var d := global_position.distance_squared_to(area.global_position)
		if d < best_d:
			best_d = d
			best = area
	return best


func _nearest_vehicle() -> CharacterBody2D:
	var best: CharacterBody2D = null
	var best_d := INF
	for body in detector.get_overlapping_bodies():
		if not body.is_in_group("vehicles") or body == current_vehicle:
			continue
		var d := global_position.distance_squared_to(body.global_position)
		if d < best_d:
			best_d = d
			best = body as CharacterBody2D
	return best


func _update_prompt() -> void:
	var text := ""
	if current_vehicle != null:
		text = tr("PROMPT_EXIT_VEHICLE") % GameState.key_label("enter_exit_vehicle")
	else:
		var target := _nearest_interactable()
		if target != null:
			text = str(target.call("get_prompt", self))
		var vehicle := _nearest_vehicle()
		if vehicle != null:
			var prompt_key := "PROMPT_HIJACK_VEHICLE" if vehicle.has_method("is_ai_traffic") and bool(vehicle.call("is_ai_traffic")) else "PROMPT_ENTER_VEHICLE"
			var vt := tr(prompt_key) % [GameState.key_label("enter_exit_vehicle"), str(vehicle.call("get_display_name"))]
			text = vt if text == "" else text + "    ·    " + vt
	GameState.set_interaction_prompt(text)


# --- Enter / exit vehicle -------------------------------------------------

func _try_enter_vehicle() -> void:
	var vehicle := _nearest_vehicle()
	if vehicle == null:
		return
	if vehicle.has_method("can_be_entered") and not bool(vehicle.call("can_be_entered")):
		GameState.push_notification(tr("NOTIF_CAR_MOVING"), "warning") # moving civilian car
		return
	current_vehicle = vehicle
	velocity = Vector2.ZERO
	visible = false
	collision_layer = 0
	collision_mask = 0
	vehicle.call("set_occupied", true, self)
	GameState.set_active_vehicle(vehicle)
	GameState.push_notification(tr("NOTIF_DRIVING") % str(vehicle.call("get_display_name")), "info")
	# AUDIO HOOK: door + engine start


func _try_exit_vehicle() -> void:
	var vehicle := current_vehicle
	var spot := _find_exit_spot(vehicle)
	if not spot.is_finite():
		GameState.push_notification(tr("NOTIF_NO_EXIT_SPACE"), "warning")
		return
	vehicle.call("set_occupied", false, null)
	current_vehicle = null
	global_position = spot
	velocity = Vector2.ZERO
	visible = true
	collision_layer = LAYER_PLAYER
	collision_mask = MASK_ON_FOOT
	facing_angle = vehicle.global_rotation
	visual.rotation = facing_angle
	GameState.set_active_vehicle(null)


## Puts the player straight into a vehicle (used when loading a save).
func force_enter_vehicle(vehicle: CharacterBody2D) -> void:
	if vehicle == null:
		return
	if current_vehicle != null:
		force_exit_vehicle()
	current_vehicle = vehicle
	velocity = Vector2.ZERO
	visible = false
	collision_layer = 0
	collision_mask = 0
	global_position = vehicle.global_position
	vehicle.call("set_occupied", true, self)
	GameState.set_active_vehicle(vehicle)


## Takes the player out of the current vehicle without looking for space (used when loading a save).
func force_exit_vehicle() -> void:
	var vehicle := current_vehicle
	if vehicle != null:
		vehicle.call("set_occupied", false, null)
	current_vehicle = null
	visible = true
	collision_layer = LAYER_PLAYER
	collision_mask = MASK_ON_FOOT
	GameState.set_active_vehicle(null)


## Looks for a free spot beside the vehicle (left, right, rear, front). Returns Vector2.INF if there is none.
func _find_exit_spot(vehicle: CharacterBody2D) -> Vector2:
	var size: Vector2 = vehicle.get("body_size")
	var side := size.y * 0.5 + 16.0
	var ends := size.x * 0.5 + 16.0
	var offsets: Array[Vector2] = [
		Vector2(0, -side), Vector2(0, side), Vector2(-ends, 0), Vector2(ends, 0),
		Vector2(-ends, -side), Vector2(-ends, side), Vector2(ends, -side), Vector2(ends, side),
	]
	var space := get_world_2d().direct_space_state
	var params := PhysicsShapeQueryParameters2D.new()
	params.shape = _probe_shape
	params.collision_mask = MASK_ON_FOOT
	params.exclude = [vehicle.get_rid()]
	for off in offsets:
		var p := vehicle.to_global(off)
		if p.x < 16.0 or p.y < 16.0 or p.x > MAP_SIZE.x - 16.0 or p.y > MAP_SIZE.y - 16.0:
			continue
		params.transform = Transform2D(0.0, p)
		if space.intersect_shape(params, 1).is_empty():
			return p
	return Vector2.INF


# --- Procedural visual ----------------------------------------------------

static func _ellipse(rx: float, ry: float, points: int) -> PackedVector2Array:
	var poly := PackedVector2Array()
	for i in points:
		var a := TAU * float(i) / float(points)
		poly.append(Vector2(cos(a) * rx, sin(a) * ry))
	return poly


func _animate_sprite(delta: float) -> void:
	if _sprite == null:
		return
	if velocity.length() > 12.0:
		_anim_time += delta
		_sprite.frame = 1 + int(_anim_time / WALK_FRAME_TIME) % 2 # frames 1–2: walking
	else:
		_anim_time = 0.0
		_sprite.frame = 0 # standing still


func _build_visual() -> void:
	var tex := ArtLibrary.load_texture(ArtLibrary.PLAYER)
	if tex != null:
		_sprite = Sprite2D.new()
		_sprite.texture = tex
		_sprite.hframes = 4
		_sprite.frame = 0
		visual.add_child(_sprite)
		return
	var shadow := Polygon2D.new()
	shadow.polygon = _ellipse(12.0, 13.0, 16)
	shadow.color = Color(0, 0, 0, 0.3)
	shadow.position = Vector2(2, 3)
	visual.add_child(shadow)
	var body := Polygon2D.new()
	body.polygon = _ellipse(9.0, 12.0, 16)
	body.color = Color(0.22, 0.32, 0.5) # jacket
	visual.add_child(body)
	var head := Polygon2D.new()
	head.polygon = _ellipse(6.0, 6.0, 12)
	head.color = Color(0.86, 0.68, 0.52)
	head.position = Vector2(1, 0)
	visual.add_child(head)
	var hair := Polygon2D.new()
	hair.polygon = _ellipse(4.5, 5.0, 10)
	hair.color = Color(0.15, 0.1, 0.08)
	hair.position = Vector2(-1.5, 0)
	visual.add_child(hair)
	var marker := Polygon2D.new()
	marker.polygon = PackedVector2Array([Vector2(9, -3), Vector2(14, 0), Vector2(9, 3)])
	marker.color = Color(1, 0.85, 0.3)
	visual.add_child(marker)


# --- Combat (Health + Weapons children, CombatDirector in the world) ------------

func _setup_combat() -> void:
	var health: Node = preload("res://scripts/components/health.gd").new()
	health.name = "Health"
	add_child(health)
	var weapons: Node = preload("res://scripts/combat/weapon_controller.gd").new()
	add_child(weapons)
	var director: Node = preload("res://scripts/combat/combat_director.gd").new()
	get_parent().call_deferred("add_child", director)
	director.ready.connect(func() -> void: director.call("attach_player", self, health, weapons), CONNECT_ONE_SHOT)


## HUD weapon slot data (see hud.gd).
func get_weapon_hud() -> Dictionary:
	var w := get_node_or_null("Weapons")
	return w.call("hud_info") if w != null else {}
