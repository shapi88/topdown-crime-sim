extends Node2D
## Combat rules (one per world, group "combat_director"), created by the player at startup.
## - Projectile pool + hit resolution: Health components, police (+heat), pedestrians (Health attached on
##   demand, fade out on death, +heat), vehicles (apply_damage).
## - Melee (fists), witnesses (+heat when firing near pedestrians / civilian drivers, who flee from gunfire).
## - Player health: vehicle impacts on foot and in a car, regeneration up to regen_cap, hurt sound (max 1 / 0.25 s).
## - Death ("WASTED", DEATH_TITLE): penalty applied exactly once per death, respawn at HospitalSpawn, autosave.
## - Arrest: data + arrest() stub (not triggered yet), respawn at PoliceStationSpawn.
## Values: res://data/combat.json via CombatData.

signal player_died(death_index: int)
signal player_respawned(where: String)

const CombatData := preload("res://scripts/combat/combat_data.gd")
const CombatSfx := preload("res://scripts/audio/combat_sfx.gd")
const ProjectilePool := preload("res://scripts/combat/projectile_pool.gd")
const Health := preload("res://scripts/components/health.gd")
const POINTS_SCENE := "res://scenes/world/combat_points.tscn"

var pool: ProjectilePool
var player: Node2D
var health: Health
var weapons: Node
var death_count: int = 0
var penalties_applied: int = 0
var dying: bool = false
var last_penalty: Dictionary = {}
var _witness_cd: float = 0.0
var _impact_cd: float = 0.0
var _hurt_cd: float = 0.0
var _last_vehicle_hp: float = -1.0
var _overlay: CanvasLayer
var _points: Node2D


func _ready() -> void:
	name = "CombatDirector"
	add_to_group("combat_director")
	pool = ProjectilePool.new()
	pool.name = "Projectiles"
	add_child(pool)
	pool.hit.connect(_on_projectile_hit)
	if ResourceLoader.exists(POINTS_SCENE):
		_points = (load(POINTS_SCENE) as PackedScene).instantiate()
		add_child(_points)
	_build_overlay()


func attach_player(p: Node2D, h: Health, w: Node) -> void:
	player = p
	health = h
	weapons = w
	w.set("director", self)
	h.max_hp = CombatData.num("player.max_hp", 100.0)
	h.hp = h.max_hp
	h.died.connect(_on_player_died)
	h.damaged.connect(_on_player_damaged)


func marker(marker_name: String) -> Node2D:
	return _points.get_node_or_null(marker_name) as Node2D if _points != null else null


# --- Projectiles & melee ------------------------------------------------------

func spawn_projectile(from: Vector2, dir: Vector2, speed: float, max_range: float, damage: float, shooter: Node, weapon_id: String) -> void:
	pool.fire(from, dir, speed, max_range, damage, shooter, weapon_id)


func melee_attack(attacker: Node2D, origin: Vector2, dir: Vector2, reach: float, damage: float, hit_sfx: String) -> int:
	var space := get_world_2d().direct_space_state
	var shape := CircleShape2D.new()
	shape.radius = 14.0
	var q := PhysicsShapeQueryParameters2D.new()
	q.shape = shape
	q.transform = Transform2D(0.0, origin + dir * maxf(reach - 14.0, 0.0))
	q.collision_mask = 4 | 16 | 32
	if attacker is CollisionObject2D:
		q.exclude = [(attacker as CollisionObject2D).get_rid()]
	var hits := 0
	for r in space.intersect_shape(q, 4):
		var c: Object = r["collider"]
		if c == attacker:
			continue
		apply_hit(c, origin, damage, attacker, "wpn_fists")
		hits += 1
	if hits > 0:
		CombatSfx.play_varied(self, CombatSfx.path_for(hit_sfx), origin, -1.0, 500.0)
	return hits


func _on_projectile_hit(collider: Object, pos: Vector2, damage: float, shooter: Node, weapon_id: String) -> void:
	apply_hit(collider, pos, damage, shooter, weapon_id)


## Applies one hit of damage to whatever was struck.
func apply_hit(collider: Object, pos: Vector2, damage: float, shooter: Node, _weapon_id: String) -> void:
	var node := collider as Node
	if node == null:
		return
	var by_player := shooter != null and shooter == player
	if node.is_in_group("pedestrians"):
		var h := _ped_health(node)
		var was_dead := h.dead
		h.damage(damage, shooter)
		# Non-lethal hit: +4, remembered per pedestrian. The killing blow tops the total up to the kill value
		# (see _on_pedestrian_died), so a kill is worth 15 in total unless the hits already gave more.
		if by_player and not was_dead and not h.dead:
			var hit_heat := CombatData.num("heat.hit_pedestrian", 4.0)
			GameState.add_heat(hit_heat)
			h.set_meta("hit_heat_granted", float(h.get_meta("hit_heat_granted", 0.0)) + hit_heat)
		if node.has_method("flee_from") and not h.dead:
			node.call("flee_from", pos)
		return
	var h2 := node.get_node_or_null("Health")
	if h2 != null and h2.has_method("damage"):
		h2.call("damage", damage, shooter)
		if by_player and node.is_in_group("police"):
			GameState.add_heat(CombatData.num("heat.hit_police", 25.0))
		return
	if node.has_method("apply_damage") and node.get("hp") != null: # vehicles
		node.call("apply_damage", damage * CombatData.num("projectile_damage_to_vehicles", 0.5))
		if by_player and node.is_in_group("police"):
			GameState.add_heat(CombatData.num("heat.hit_police", 25.0))


func _ped_health(ped: Node) -> Health:
	var h := ped.get_node_or_null("Health") as Health
	if h == null:
		h = Health.new(CombatData.num("pedestrian.max_hp", 30.0))
		h.name = "Health"
		ped.add_child(h)
		h.died.connect(_on_pedestrian_died.bind(ped))
	return h


func _on_pedestrian_died(source: Node, ped: Node) -> void:
	if source == player:
		var granted := 0.0
		var h := ped.get_node_or_null("Health")
		if h != null:
			granted = float(h.get_meta("hit_heat_granted", 0.0))
		GameState.add_heat(maxf(0.0, CombatData.num("heat.kill_pedestrian", 15.0) - granted))
	if ped.has_method("knock_down"):
		ped.call("knock_down", Vector2.ZERO, false)
	var c := ped as CanvasItem
	var tw := create_tween()
	tw.tween_property(c, "modulate:a", 0.0, CombatData.num("pedestrian.fade_time", 1.2))
	tw.tween_callback(func() -> void:
		if not is_instance_valid(ped):
			return
		var h := ped.get_node_or_null("Health")
		if h != null:
			ped.remove_child(h)
			h.queue_free()
		c.modulate.a = 1.0
		var spawner := get_tree().get_first_node_in_group("traffic_spawner")
		if spawner != null and spawner.has_method("recycle_pedestrian"):
			spawner.call("recycle_pedestrian", ped)
		else:
			ped.queue_free())


## Witnesses: +heat (once per cooldown) when a pedestrian or civilian driver is near; nearby pedestrians flee.
func on_player_fired(pos: Vector2) -> bool:
	var radius := CombatData.num("heat.witness_radius", 320.0)
	var flee_r := CombatData.num("pedestrian.flee_radius", 500.0)
	var witnessed := false
	for ped in get_tree().get_nodes_in_group("pedestrians"):
		var p2 := ped as Node2D
		if p2 == null or not p2.is_visible_in_tree():
			continue
		var d := p2.global_position.distance_to(pos)
		if d < radius:
			witnessed = true
		if d < flee_r and ped.has_method("flee_from"):
			ped.call("flee_from", pos)
	if not witnessed:
		for car in get_tree().get_nodes_in_group("ai_traffic"):
			var c2 := car as Node2D
			if c2 != null and c2.is_visible_in_tree() and c2.global_position.distance_to(pos) < radius:
				witnessed = true
				break
	if witnessed and _witness_cd <= 0.0:
		_witness_cd = CombatData.num("heat.witness_cooldown", 3.0)
		GameState.add_heat(CombatData.num("heat.fire_with_witnesses", 10.0))
		return true
	return false


# --- Player health ------------------------------------------------------------

func _physics_process(delta: float) -> void:
	_witness_cd = maxf(_witness_cd - delta, 0.0)
	_impact_cd = maxf(_impact_cd - delta, 0.0)
	_hurt_cd = maxf(_hurt_cd - delta, 0.0)
	if player == null or health == null or dying:
		return
	var vehicle: Node = GameState.active_vehicle if is_instance_valid(GameState.active_vehicle) else null
	if vehicle != null:
		var vhp := float(vehicle.get("hp"))
		if _last_vehicle_hp >= 0.0 and _last_vehicle_hp - vhp >= CombatData.num("vehicle_impact.in_car_min", 4.0):
			health.damage((_last_vehicle_hp - vhp) * CombatData.num("vehicle_impact.in_car_share", 0.3), vehicle)
		_last_vehicle_hp = vhp
	else:
		_last_vehicle_hp = -1.0
		if _impact_cd <= 0.0:
			_check_run_over()
	# Regeneration up to regen_cap only.
	var cap := CombatData.num("player.regen_cap", 30.0)
	if health.hp < cap and Time.get_ticks_msec() / 1000.0 - health.last_damage_time > CombatData.num("player.regen_delay", 5.0):
		health.heal(CombatData.num("player.regen_rate", 1.0) * delta, cap)


func _check_run_over() -> void:
	var min_speed := CombatData.num("vehicle_impact.min_speed", 150.0)
	for v in get_tree().get_nodes_in_group("vehicles"):
		var body := v as CharacterBody2D
		if body == null or not body.is_visible_in_tree():
			continue
		var to_player := player.global_position - body.global_position
		if to_player.length() > 34.0:
			continue
		var closing := body.velocity.dot(to_player.normalized())
		if closing > min_speed:
			_impact_cd = CombatData.num("vehicle_impact.cooldown", 0.6)
			health.damage(closing * CombatData.num("vehicle_impact.damage_per_speed", 0.12), body)
			return


func _on_player_damaged(_amount: float, _source: Node) -> void:
	if _hurt_cd <= 0.0:
		_hurt_cd = CombatData.num("player.hurt_sfx_min_interval", 0.25)
		CombatSfx.play_varied(self, CombatSfx.PLAYER_HURT, player.global_position, -2.0, 600.0)


# --- Death & arrest -----------------------------------------------------------

func _on_player_died(_source: Node) -> void:
	if dying:
		return
	dying = true
	death_count += 1
	player_died.emit(death_count)
	apply_death_penalty()
	if weapons != null:
		weapons.set("input_enabled", false)
	_show_overlay(true)
	get_tree().create_timer(CombatData.num("death.overlay_time", 3.0), false).timeout.connect(respawn_after_death)


## Death penalty, exactly once per death (idempotent for the same death).
func apply_death_penalty() -> Dictionary:
	if penalties_applied >= death_count:
		return last_penalty
	penalties_applied = death_count
	var before := GameState.money
	var lost_cash := int(floor(before * CombatData.num("death.cash_loss_fraction", 0.2)))
	var bill := int(CombatData.num("death.hospital_bill", 150.0))
	_set_money(maxi(before - lost_cash - bill, 0))
	var lost_product := 0
	if CombatData.value("death.lose_carried_product", true) == true:
		lost_product = _clear_carried_product()
	if weapons != null:
		weapons.call("lose_magazines")
	var heat_before := GameState.heat
	_set_heat(death_heat(GameState.wanted_level))
	last_penalty = {"cash_before": before, "cash_lost": lost_cash, "bill": bill, "cash_after": GameState.money,
		"product_lost": lost_product, "heat_before": heat_before, "heat_after": GameState.heat}
	return last_penalty


## Heat after death: one wanted level down, to the minimum of the level below (thresholds [0,30,60,85]).
static func death_heat(level: int) -> float:
	var th: Array = GameState.WANTED_THRESHOLDS # single source of the wanted thresholds
	if level <= 0:
		return 0.0
	return float(th[clampi(level - 1, 0, th.size() - 1)])


func respawn_after_death() -> void:
	_respawn_at("HospitalSpawn", CombatData.num("death.respawn_hp", 50.0))
	_show_overlay(false)
	dying = false
	if not last_penalty.is_empty():
		GameState.push_notification(tr("NOTIF_DEATH_PENALTY") % [GameState.format_money(int(last_penalty["cash_lost"])), GameState.format_money(int(last_penalty["bill"]))], "warning")
	if has_node("/root/SaveManager"):
		get_node("/root/SaveManager").call("autosave", "respawn", true)
	player_respawned.emit("HospitalSpawn")


## Arrest stub (not triggered in Sprint 2): fine 300 + 25 % of cash (cash never below 0), lose product
## and weapons, Heat 0, respawn at PoliceStationSpawn.
func arrest() -> Dictionary:
	var before := GameState.money
	var fine := int(CombatData.num("arrest.fine", 300.0)) + int(floor(before * CombatData.num("arrest.fine_cash_fraction", 0.25)))
	_set_money(maxi(before - fine, 0))
	var lost_product := _clear_carried_product()
	if weapons != null and CombatData.value("arrest.lose_weapons", true) == true:
		weapons.call("strip_weapons")
	_set_heat(CombatData.num("arrest.heat_after", 0.0))
	_respawn_at("PoliceStationSpawn", health.hp if health != null else 100.0)
	return {"cash_before": before, "fine": fine, "cash_after": GameState.money, "product_lost": lost_product}


func _respawn_at(marker_name: String, hp: float) -> void:
	if player == null:
		return
	_force_exit_vehicle()
	var m := marker(marker_name)
	if m != null:
		player.global_position = m.global_position
	if player is CharacterBody2D:
		(player as CharacterBody2D).velocity = Vector2.ZERO
	if health != null:
		health.revive(hp)
	if weapons != null:
		weapons.set("input_enabled", true)
	pool.clear()


func _force_exit_vehicle() -> void:
	var v: Node = player.get("current_vehicle")
	if v == null or not is_instance_valid(v):
		return
	if player.has_method("force_exit_vehicle"):
		player.call("force_exit_vehicle")
		return
	v.call("set_occupied", false, null)
	player.set("current_vehicle", null)
	player.visible = true
	player.set("collision_layer", 2)
	player.set("collision_mask", 1 | 4 | 16)
	GameState.set_active_vehicle(null)


func _set_money(value: int) -> void:
	GameState.money = maxi(value, 0)
	GameState.money_changed.emit(GameState.money)


func _clear_carried_product() -> int:
	var total := 0
	for id in GameState.product_stock.keys():
		total += int(GameState.product_stock[id])
		GameState.product_stock[id] = 0
	GameState.inventory_changed.emit()
	return total


func _set_heat(value: float) -> void:
	GameState.heat = clampf(value, 0.0, GameState.HEAT_MAX)
	GameState.heat_changed.emit(GameState.heat)
	GameState.call("_recompute_wanted_level")


func _build_overlay() -> void:
	_overlay = CanvasLayer.new()
	_overlay.layer = 15
	_overlay.visible = false
	add_child(_overlay)
	var dim := ColorRect.new()
	dim.color = Color(0.25, 0.0, 0.0, 0.45)
	dim.set_anchors_preset(Control.PRESET_FULL_RECT)
	dim.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_overlay.add_child(dim)
	var title := Label.new()
	title.name = "Title"
	title.text = tr("DEATH_TITLE")
	title.theme_type_variation = "HUDTitle"
	title.add_theme_color_override("font_color", Color8(0xE2, 0x2E, 0x20))
	title.add_theme_font_size_override("font_size", 20)
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	title.set_anchors_preset(Control.PRESET_FULL_RECT)
	_overlay.add_child(title)


func _show_overlay(on: bool) -> void:
	_overlay.visible = on


func is_overlay_visible() -> bool:
	return _overlay.visible
