extends Node2D
## Player weapons (child "Weapons" of the player). Owns the WeaponState list, reads input, aims and fires.
## Controls (registered at runtime if missing):
##   fire: left mouse / RT (on foot) · weapon_next / weapon_prev: E-less scheme Q / Tab, mouse wheel, RB / LB (on foot)
##   reload: R / gamepad B (on foot) · aim: mouse or right stick, falling back to the facing direction.
## No shooting while driving. Fists always owned; values from res://data/weapons.json.

signal weapon_changed(id: String)
signal fired(id: String, shots: int)
signal ammo_changed

const CombatData := preload("res://scripts/combat/combat_data.gd")
const WeaponState := preload("res://scripts/combat/weapon_state.gd")
const CombatSfx := preload("res://scripts/audio/combat_sfx.gd")
const MUZZLE := 18.0
const STICK_DEADZONE := 0.35

var weapons: Array = [] # WeaponState, in weapon_order()
var current: int = 0
var aim_dir := Vector2.RIGHT
var input_enabled: bool = true
var trigger_override: int = -1 # tests: -1 = read input, 0/1 = forced trigger state
var director: Node = null
var _player: Node2D
var _smg_pool: Array[AudioStreamPlayer2D] = []
var _smg_idx: int = 0
var _using_stick_aim: bool = false


func _ready() -> void:
	name = "Weapons"
	_player = get_parent() as Node2D
	_register_actions()
	reset_loadout()
	if GameState.has_signal("vehicle_changed"):
		GameState.vehicle_changed.connect(func(_v: Node2D) -> void: cancel_reload())
	var smg := CombatData.weapon("wpn_smg")
	if not smg.is_empty():
		_smg_pool = CombatSfx.make_pool(self, CombatSfx.path_for(str((smg.get("sfx", {}) as Dictionary).get("fire", ""))))


static func _register_actions() -> void:
	_add("fire", [], [MOUSE_BUTTON_LEFT], [], [[JOY_AXIS_TRIGGER_RIGHT, 1.0]])
	_add("weapon_next", [KEY_TAB], [MOUSE_BUTTON_WHEEL_UP], [JOY_BUTTON_RIGHT_SHOULDER], [])
	_add("weapon_prev", [KEY_Q], [MOUSE_BUTTON_WHEEL_DOWN], [JOY_BUTTON_LEFT_SHOULDER], [])
	_add("reload", [KEY_R], [], [JOY_BUTTON_B], [])
	_add("aim_right", [], [], [], [[JOY_AXIS_RIGHT_X, 1.0]])
	_add("aim_left", [], [], [], [[JOY_AXIS_RIGHT_X, -1.0]])
	_add("aim_down", [], [], [], [[JOY_AXIS_RIGHT_Y, 1.0]])
	_add("aim_up", [], [], [], [[JOY_AXIS_RIGHT_Y, -1.0]])


static func _add(action: String, keys: Array, mouse: Array, buttons: Array, axes: Array) -> void:
	if InputMap.has_action(action):
		return
	InputMap.add_action(action, 0.3)
	for k in keys:
		var e := InputEventKey.new()
		e.physical_keycode = k
		InputMap.action_add_event(action, e)
	for m in mouse:
		var e := InputEventMouseButton.new()
		e.button_index = m
		InputMap.action_add_event(action, e)
	for b in buttons:
		var e := InputEventJoypadButton.new()
		e.button_index = b
		InputMap.action_add_event(action, e)
	for a: Array in axes:
		var e := InputEventJoypadMotion.new()
		e.axis = a[0]
		e.axis_value = a[1]
		InputMap.action_add_event(action, e)


## Starting loadout: fists + pistol with one magazine and no reserve (weapons.json "starting_loadout").
func reset_loadout() -> void:
	weapons.clear()
	var loadout := CombatData.starting_loadout()
	for id: String in CombatData.weapon_order():
		var d := CombatData.weapon(id)
		if d.get("always_owned", false) == true or loadout.has(id):
			var l: Dictionary = loadout.get(id, {})
			weapons.append(WeaponState.new(id, d, int(l.get("mag", 0)), int(l.get("reserve", 0))))
	current = 0
	weapon_changed.emit(current_id())
	ammo_changed.emit()


func current_weapon() -> RefCounted:
	return weapons[current] if current < weapons.size() else null


func current_id() -> String:
	var w := current_weapon()
	return str(w.get("id")) if w != null else ""


func get_weapon(id: String) -> RefCounted:
	for w in weapons:
		if str(w.get("id")) == id:
			return w
	return null


func owns(id: String) -> bool:
	return get_weapon(id) != null


## Gives a weapon (purchase / pickup). Keeps the existing ammo when already owned.
func give_weapon(id: String, mag: int = -1, reserve: int = 0) -> bool:
	if owns(id):
		return false
	var d := CombatData.weapon(id)
	if d.is_empty():
		return false
	var w: RefCounted = WeaponState.new(id, d, int(d.get("mag_size", 0)) if mag < 0 else mag, reserve)
	var order := CombatData.weapon_order()
	var at := weapons.size()
	for i in weapons.size():
		if order.find(str(weapons[i].get("id"))) > order.find(id):
			at = i
			break
	weapons.insert(at, w)
	if at <= current and weapons.size() > 1 and at != current:
		current += 1
	ammo_changed.emit()
	return true


## Removes every weapon except the always-owned ones (arrest).
func strip_weapons() -> void:
	var keep: Array = []
	for w in weapons:
		if (w.get("def") as Dictionary).get("always_owned", false) == true:
			keep.append(w)
	weapons = keep
	current = 0
	weapon_changed.emit(current_id())
	ammo_changed.emit()


func switch_by(step: int) -> void:
	if weapons.size() < 2:
		return
	cancel_reload()
	current = posmod(current + step, weapons.size())
	weapon_changed.emit(current_id())
	ammo_changed.emit()


func select(id: String) -> bool:
	for i in weapons.size():
		if str(weapons[i].get("id")) == id:
			if i != current:
				cancel_reload()
				current = i
				weapon_changed.emit(id)
			return true
	return false


func cancel_reload() -> void:
	for w in weapons:
		w.call("cancel_reload")


func request_reload() -> bool:
	var w := current_weapon()
	if w == null or GameState.in_vehicle:
		return false
	if w.call("start_reload"):
		CombatSfx.play_varied(self, CombatSfx.RELOAD, global_position, -2.0, 600.0)
		return true
	return false


## Ammo pickup: adds to the reserve of an owned weapon, capped at reserve_max. Returns rounds taken.
func add_ammo(id: String, amount: int) -> int:
	var w := get_weapon(id)
	if w == null:
		return 0
	var taken: int = w.call("add_ammo", amount)
	if taken > 0:
		ammo_changed.emit()
	return taken


## Death: magazines are lost, reserves stay; reloads are cancelled.
func lose_magazines() -> void:
	cancel_reload()
	for w in weapons:
		w.set("mag", 0)
	ammo_changed.emit()


func weapon_name(id: String) -> String:
	return str(CombatData.weapon(id).get("name_key", id))


func hud_info() -> Dictionary:
	var w := current_weapon()
	if w == null:
		return {}
	var d: Dictionary = w.get("def")
	return {
		"id": str(w.get("id")), "name": tr(str(d.get("name_key", w.get("id")))), "icon_frame": int(d.get("icon_frame", 0)),
		"mag": int(w.get("mag")), "mag_size": int(d.get("mag_size", 0)), "reserve": int(w.get("reserve")),
		"melee": d.get("melee", false) == true, "reloading": w.call("is_reloading"),
	}


func _unhandled_input(event: InputEvent) -> void:
	if not input_enabled or GameState.in_vehicle or get_tree().paused:
		return
	if event.is_action_pressed("weapon_next"):
		switch_by(1)
	elif event.is_action_pressed("weapon_prev"):
		switch_by(-1)
	elif event.is_action_pressed("reload"):
		request_reload()
	elif event is InputEventMouseMotion:
		_using_stick_aim = false


func _process(delta: float) -> void:
	_update_aim()
	var w := current_weapon()
	if w == null:
		return
	var trigger := false
	if trigger_override >= 0:
		trigger = trigger_override == 1
	elif input_enabled and not GameState.in_vehicle:
		trigger = Input.is_action_pressed("fire")
	if GameState.in_vehicle:
		trigger = false # no shooting while driving
	var before_mag: int = w.get("mag")
	var res: Dictionary = w.call("tick", delta, trigger)
	if res["reloaded"] or int(w.get("mag")) != before_mag:
		ammo_changed.emit()
	if int(res["dry"]) > 0:
		CombatSfx.play_varied(self, CombatSfx.DRY_FIRE, global_position, -4.0, 500.0)
	for i in int(res["shots"]):
		_shoot(w)


func _update_aim() -> void:
	var stick := Input.get_vector("aim_left", "aim_right", "aim_up", "aim_down")
	if stick.length() > STICK_DEADZONE:
		aim_dir = stick.normalized()
		_using_stick_aim = true
	elif not _using_stick_aim and not GameState.using_gamepad and DisplayServer.get_name() != "headless":
		var to_mouse := get_global_mouse_position() - global_position
		if to_mouse.length() > 4.0:
			aim_dir = to_mouse.normalized()
	elif _player != null and _player.get("facing_angle") != null:
		aim_dir = Vector2.from_angle(float(_player.get("facing_angle")))


func _shoot(w: RefCounted) -> void:
	var d: Dictionary = w.get("def")
	var id := str(w.get("id"))
	var origin := global_position + aim_dir * MUZZLE
	var sfx: Dictionary = d.get("sfx", {})
	if d.get("melee", false) == true:
		CombatSfx.play_varied(self, CombatSfx.path_for(str(sfx.get("fire", ""))), global_position, -2.0, 500.0)
		if director != null:
			director.call("melee_attack", _player, origin, aim_dir, float(d.get("range", 30)), float(d.get("damage", 10)), str(sfx.get("hit", "")))
		fired.emit(id, 1)
		return
	if id == "wpn_smg" and not _smg_pool.is_empty():
		_smg_idx = CombatSfx.play_pooled(_smg_pool, _smg_idx, origin)
	else:
		CombatSfx.play_varied(self, CombatSfx.path_for(str(sfx.get("fire", ""))), origin) # once per shot, not per pellet
	var pellets := maxi(int(d.get("pellets", 1)), 1)
	var spread := deg_to_rad(float(d.get("spread", 0.0)))
	for p in pellets:
		var a := randf_range(-spread * 0.5, spread * 0.5)
		if pellets > 1:
			a = lerpf(-spread * 0.5, spread * 0.5, (float(p) + randf()) / pellets)
		if director != null:
			director.call("spawn_projectile", origin, aim_dir.rotated(a), float(d.get("projectile_speed", 1200)), float(d.get("range", 500)), float(d.get("damage", 10)), _player, id)
	if director != null:
		director.call("on_player_fired", global_position)
	fired.emit(id, 1)
