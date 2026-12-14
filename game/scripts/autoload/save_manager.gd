extends Node
## Save/load system (autoload "SaveManager", registered after GameState).
##
## File: user://save.json (JSON, "version" field). Writes are atomic:
##   1. serialise to save.json.tmp and close it
##   2. re-read the .tmp and validate that it parses
##   3. copy the current save.json (if it still validates) to save.json.bak (via save.json.bak.tmp + rename)
##   4. rename .tmp -> save.json with DirAccess.rename_absolute (atomic replace)
## Loading tries save.json, then save.json.bak (with a warning), then the Sprint 1 file
## (user://savegame.json, migrated). A bad file never crashes the game: it starts a new game instead.
##
## Autosave: after each sale, when leaving a vehicle, every 120 s of play and on clean quit.
## At most one autosave every 10 s (the quit save ignores the throttle).
##
## Persistent objects: nodes in the "vehicles" group (except those also in the "ai_traffic" group),
## nodes in the "persistent_state" group that implement get_save_state()/apply_save_state(), and
## (extension hook for shops, markets, ...) every node in the "saveable" group that implements
## get_save_state() -> Dictionary and load_save_state(d: Dictionary), keyed by its stable "save_key" property.
## Entries whose node does not exist when loading are kept in the file, so they survive a save from a scene
## where that system is missing.
## STEAM HOOK: Steam Cloud (Auto-Cloud) should sync save.json and save.json.bak.

signal saved(reason: String)
signal loaded(source: String)

const SAVE_VERSION := 1
const SAVE_FILE := "save.json"
const TMP_FILE := "save.json.tmp"
const BAK_FILE := "save.json.bak"
const LEGACY_FILE := "savegame.json" # Sprint 1 quick save (flat format, migrated as version 0)
const AUTOSAVE_INTERVAL := 120.0
const AUTOSAVE_MIN_GAP := 10.0
const TOAST_TIME := 1.6
const SAVE_DIR_ENV := "TDCS_SAVE_DIR" # tests point this at a scratch folder
const AI_TRAFFIC_GROUP := "ai_traffic"
const PERSISTENT_GROUP := "persistent_state"
const SAVEABLE_GROUP := "saveable"

## Migration hook: version -> method that upgrades a dictionary from that version to version + 1.
const MIGRATIONS := {
	0: "_migrate_v0_to_v1",
}

var play_time: float = 0.0
var last_load_source: String = "" # "main", "backup", "legacy" or "" (new game)
var last_error: String = ""

var _save_dir: String = "user://"
var _autosave_timer: float = 0.0
var _last_autosave_msec: int = -1000000
var _was_in_vehicle: bool = false
var _applying: bool = false
var _toast_layer: CanvasLayer
var _toast_label: Label
var _toast_tween: Tween
var _orphan_saveables: Dictionary = {} # loaded "saveable" entries with no matching node (kept on the next save)


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_PAUSABLE # play time and the autosave timer stop while paused
	var env_dir := OS.get_environment(SAVE_DIR_ENV)
	if env_dir != "":
		set_save_dir(env_dir)
	_build_toast()
	GameState.vehicle_changed.connect(_on_vehicle_changed)
	if GameState.has_signal("sale_completed"):
		GameState.connect("sale_completed", _on_sale_completed)


func _process(delta: float) -> void:
	if not _game_running():
		return
	play_time += delta
	_autosave_timer += delta
	if _autosave_timer >= AUTOSAVE_INTERVAL:
		_autosave_timer = 0.0
		autosave("interval")


# --- Paths ----------------------------------------------------------------

func set_save_dir(dir: String) -> void:
	_save_dir = dir if dir.ends_with("/") else dir + "/"
	DirAccess.make_dir_recursive_absolute(_abs(_save_dir))


func get_save_dir() -> String:
	return _save_dir


func save_path() -> String:
	return _save_dir + SAVE_FILE


func tmp_path() -> String:
	return _save_dir + TMP_FILE


func bak_path() -> String:
	return _save_dir + BAK_FILE


func legacy_path() -> String:
	return _save_dir + LEGACY_FILE


func _abs(path: String) -> String:
	return ProjectSettings.globalize_path(path)


func has_save() -> bool:
	return FileAccess.file_exists(save_path()) or FileAccess.file_exists(bak_path()) or FileAccess.file_exists(legacy_path())


# --- Game start / new game -------------------------------------------------

## Called by main.gd once the world is ready: loads the save if there is one, otherwise it is a new game.
func on_world_ready() -> void:
	_autosave_timer = 0.0
	_was_in_vehicle = GameState.in_vehicle
	_remove_leftover_tmp()
	if has_save():
		if not load_game(false):
			play_time = 0.0 # nothing loadable: new game (load_game already logged a warning)
	else:
		play_time = 0.0
		last_load_source = ""


## Deletes every save file, resets the state and reloads the scene.
func new_game() -> void:
	for path: String in [save_path(), tmp_path(), bak_path(), bak_path() + ".tmp", legacy_path()]:
		if FileAccess.file_exists(path):
			DirAccess.remove_absolute(_abs(path))
	play_time = 0.0
	_autosave_timer = 0.0
	last_load_source = ""
	_orphan_saveables.clear()
	var tree := get_tree()
	tree.paused = false
	GameState.set_active_vehicle(null)
	GameState.reset_state()
	if tree.current_scene != null:
		tree.reload_current_scene()


# --- Saving ---------------------------------------------------------------

## Throttled save (max one every AUTOSAVE_MIN_GAP seconds unless forced). Returns true if a save was written.
func autosave(reason: String, force: bool = false) -> bool:
	if _applying or not _game_running():
		return false
	var now := Time.get_ticks_msec()
	if not force and now - _last_autosave_msec < int(AUTOSAVE_MIN_GAP * 1000.0):
		return false
	_last_autosave_msec = now
	return save_game(reason)


## Called from GameState's clean-quit path, before quit(). Ignores the throttle.
func save_on_quit() -> bool:
	return autosave("quit", true)


## Writes the save atomically. Returns false (and keeps the previous files intact) on failure.
func save_game(reason: String = "manual") -> bool:
	last_error = ""
	var data := collect_state()
	var text := JSON.stringify(data, "\t")
	DirAccess.make_dir_recursive_absolute(_abs(_save_dir))
	# 1) write the temporary file and close it
	var file := FileAccess.open(tmp_path(), FileAccess.WRITE)
	if file == null:
		return _save_failed(error_string(FileAccess.get_open_error()))
	file.store_string(text)
	file.flush()
	file.close()
	# 2) re-read and validate
	var check := _read_and_validate(tmp_path())
	if check.is_empty():
		DirAccess.remove_absolute(_abs(tmp_path()))
		return _save_failed("validation")
	# 3) keep the previous good save as .bak
	# Only a save.json that still validates replaces the backup, so a damaged file never overwrites a good .bak.
	if FileAccess.file_exists(save_path()) and not _read_and_validate(save_path()).is_empty():
		# Copy to a temporary name, then rename, so a crash mid-copy never leaves a half-written .bak.
		var err := DirAccess.copy_absolute(_abs(save_path()), _abs(bak_path() + ".tmp"))
		if err == OK:
			err = DirAccess.rename_absolute(_abs(bak_path() + ".tmp"), _abs(bak_path()))
		if err != OK:
			push_warning("SaveManager: could not back up the save (%s)" % error_string(err))
	# 4) atomic replace
	var rerr := DirAccess.rename_absolute(_abs(tmp_path()), _abs(save_path()))
	if rerr != OK:
		return _save_failed(error_string(rerr))
	_autosave_timer = 0.0
	if reason != "quit":
		show_toast(tr("SAVE_TOAST"))
	saved.emit(reason)
	return true


func _save_failed(why: String) -> bool:
	last_error = why
	push_warning("SaveManager: save failed (%s)" % why)
	GameState.push_notification(tr("NOTIF_SAVE_ERROR") % why, "warning")
	return false


## Builds the save dictionary from GameState and the persistent nodes.
func collect_state() -> Dictionary:
	var gs := GameState
	var data := {
		"version": SAVE_VERSION,
		"game_version": str(ProjectSettings.get_setting("application/config/version", "")),
		"saved_at": Time.get_datetime_string_from_system(true),
		"play_time": play_time,
		"economy": {
			"money": gs.money,
			"raw_materials": gs.raw_materials.duplicate(),
			"product_stock": gs.product_stock.duplicate(),
			"carry_capacity": gs.carry_capacity,
			"unlocked_upgrades": _get_upgrades(),
		},
		"police": {
			"heat": gs.heat,
			"wanted_level": gs.wanted_level,
		},
		"world": {
			"district": gs.current_district,
			"day_count": gs.day_count,
			"day_time": gs.day_time,
			"stations": {},
		},
		"player": {},
		"vehicles": [],
	}
	var player := _player()
	var active := gs.active_vehicle
	var active_valid := active != null and is_instance_valid(active)
	var player_data := {
		"in_vehicle": gs.in_vehicle and active_valid,
		"vehicle": str(active.name) if active_valid else "",
	}
	if player != null:
		player_data["position"] = _vec(player.global_position)
		player_data["facing"] = float(player.get("facing_angle"))
	data["player"] = player_data
	var vehicles: Array = []
	for v in _persistent_vehicles():
		vehicles.append({
			"id": str(v.name),
			"position": _vec(v.global_position),
			"rotation": v.global_rotation,
			"hp": float(v.get("hp")),
			"damage_frame": int(v.call("damage_frame")) if v.has_method("damage_frame") else 0,
		})
	data["vehicles"] = vehicles
	var stations := {}
	for node in get_tree().get_nodes_in_group(PERSISTENT_GROUP):
		if node.has_method("get_save_state"):
			stations[_node_key(node)] = node.call("get_save_state")
	data["world"]["stations"] = stations
	data["saveables"] = collect_saveables()
	return data


## State of every node in the "saveable" group, keyed by save_key. Unmatched loaded entries are preserved.
func collect_saveables() -> Dictionary:
	var out := _orphan_saveables.duplicate(true)
	for node in get_tree().get_nodes_in_group(SAVEABLE_GROUP):
		var key := _saveable_key(node)
		if key == "" or not node.has_method("get_save_state"):
			continue
		var state: Variant = node.call("get_save_state")
		if state is Dictionary:
			out[key] = state
		else:
			push_warning("SaveManager: %s.get_save_state() did not return a Dictionary" % key)
	return out


func apply_saveables(entries: Variant) -> void:
	_orphan_saveables.clear()
	if not (entries is Dictionary):
		return
	var remaining := (entries as Dictionary).duplicate(true)
	for node in get_tree().get_nodes_in_group(SAVEABLE_GROUP):
		var key := _saveable_key(node)
		if key == "" or not remaining.has(key) or not node.has_method("load_save_state"):
			continue
		var state: Variant = remaining[key]
		remaining.erase(key)
		if state is Dictionary:
			node.call("load_save_state", state)
	_orphan_saveables = remaining


func _saveable_key(node: Node) -> String:
	var key: Variant = node.get("save_key")
	if key == null or str(key) == "":
		push_warning("SaveManager: node %s is in group 'saveable' without a save_key" % node.name)
		return ""
	return str(key)


# --- Loading --------------------------------------------------------------

## Loads the best available save: save.json, then .bak (warning), then the Sprint 1 file.
## Returns false if nothing valid exists (the current state is left untouched).
func load_game(notify: bool = true) -> bool:
	_remove_leftover_tmp()
	var data := _read_and_validate(save_path())
	var source := "main"
	if data.is_empty():
		var main_exists := FileAccess.file_exists(save_path())
		data = _read_and_validate(bak_path())
		source = "backup"
		if not data.is_empty() and main_exists:
			push_warning("SaveManager: save.json is unreadable, loaded save.json.bak instead")
	if data.is_empty():
		data = _read_and_validate(legacy_path(), true)
		source = "legacy"
	if data.is_empty():
		last_load_source = ""
		if FileAccess.file_exists(save_path()) or FileAccess.file_exists(bak_path()):
			push_warning("SaveManager: no valid save found (%s); starting a new game" % last_error)
			GameState.push_notification(tr("NOTIF_SAVE_CORRUPT"), "warning")
		elif notify:
			GameState.push_notification(tr("NOTIF_NO_SAVE"), "warning")
		return false
	apply_state(data)
	last_load_source = source
	if source == "backup" and FileAccess.file_exists(save_path()):
		GameState.push_notification(tr("NOTIF_SAVE_FALLBACK_BAK"), "warning")
	elif notify:
		GameState.push_notification(tr("NOTIF_LOADED"), "info")
	loaded.emit(source)
	return true


## Reads, parses, migrates and validates a save file. Returns {} if it is unusable.
func _read_and_validate(path: String, legacy: bool = false) -> Dictionary:
	if not FileAccess.file_exists(path):
		return {}
	var text := FileAccess.get_file_as_string(path)
	if text.is_empty():
		last_error = "empty file"
		return {}
	var json := JSON.new()
	if json.parse(text) != OK: # JSON.new().parse() reports errors without logging them
		last_error = "parse error"
		return {}
	var parsed: Variant = json.data
	if typeof(parsed) != TYPE_DICTIONARY:
		last_error = "not an object"
		return {}
	var data: Dictionary = parsed
	if legacy:
		data = {"version": 0, "legacy": data}
	return migrate(data)


## Runs the migration chain up to SAVE_VERSION and validates the result. Returns {} if unusable.
func migrate(data: Dictionary) -> Dictionary:
	var v: Variant = data.get("version", null)
	if typeof(v) != TYPE_INT and typeof(v) != TYPE_FLOAT:
		last_error = "missing version"
		return {}
	var version := int(v)
	if version > SAVE_VERSION:
		last_error = "unknown version %d" % version
		return {}
	while version < SAVE_VERSION:
		if not MIGRATIONS.has(version):
			last_error = "no migration from version %d" % version
			return {}
		var next: Variant = call(str(MIGRATIONS[version]), data)
		if typeof(next) != TYPE_DICTIONARY:
			last_error = "migration %d failed" % version
			return {}
		data = next
		version = int(data.get("version", version + 1))
	if not _is_valid(data):
		last_error = "invalid content"
		return {}
	return data


func _is_valid(data: Dictionary) -> bool:
	if not (data.get("economy") is Dictionary) or not (data.get("police") is Dictionary):
		return false
	if not (data.get("world") is Dictionary) or not (data.get("player") is Dictionary):
		return false
	if not (data.get("vehicles") is Array):
		return false
	if data.has("saveables") and not (data["saveables"] is Dictionary):
		return false
	var money: Variant = (data["economy"] as Dictionary).get("money")
	return typeof(money) == TYPE_INT or typeof(money) == TYPE_FLOAT


## Version 0 = the flat Sprint 1 quick save (user://savegame.json).
func _migrate_v0_to_v1(data: Dictionary) -> Dictionary:
	var old: Dictionary = data.get("legacy", data)
	var pos: Variant = old.get("player_position", null)
	var player := {"in_vehicle": false, "vehicle": ""}
	if pos is Array and (pos as Array).size() == 2:
		player["position"] = pos
	return {
		"version": 1,
		"play_time": 0.0,
		"economy": {
			"money": old.get("money", GameState.STARTING_MONEY),
			"raw_materials": old.get("raw_materials", {}),
			"product_stock": old.get("product_stock", {}),
			"carry_capacity": old.get("carry_capacity", GameState.BASE_CARRY_CAPACITY),
			"unlocked_upgrades": [],
		},
		"police": {"heat": old.get("heat", 0.0)},
		"world": {
			"district": old.get("district", GameState.current_district),
			"day_count": old.get("day_count", 1),
			"day_time": old.get("day_time", 30.0),
			"stations": {},
		},
		"player": player,
		"vehicles": [],
	}


## Applies a validated save dictionary to GameState and the live scene.
func apply_state(data: Dictionary) -> void:
	_applying = true
	var gs := GameState
	var eco: Dictionary = data["economy"]
	var police: Dictionary = data["police"]
	var world: Dictionary = data["world"]
	var pdata: Dictionary = data["player"]
	play_time = maxf(_num(data.get("play_time", 0.0), 0.0), 0.0)
	gs.money = maxi(int(_num(eco.get("money"), gs.STARTING_MONEY)), 0)
	gs.carry_capacity = maxi(int(_num(eco.get("carry_capacity"), gs.BASE_CARRY_CAPACITY)), 0)
	gs.raw_materials = gs.ProductDB.empty_material_dict()
	_merge_ints(gs.raw_materials, eco.get("raw_materials", {}))
	gs.product_stock = gs.ProductDB.empty_product_dict()
	_merge_ints(gs.product_stock, eco.get("product_stock", {}))
	var ups: Variant = eco.get("unlocked_upgrades", [])
	if "unlocked_upgrades" in gs:
		var list: Array[String] = []
		if ups is Array:
			for u: Variant in ups:
				list.append(str(u))
		gs.set("unlocked_upgrades", list)
	gs.heat = clampf(_num(police.get("heat"), 0.0), 0.0, gs.HEAT_MAX)
	gs.wanted_level = gs._level_for_heat(gs.heat)
	gs._time_since_heat = 0.0
	gs.current_district = str(world.get("district", gs.current_district))
	gs.day_count = maxi(int(_num(world.get("day_count"), 1)), 1)
	gs.day_time = clampf(_num(world.get("day_time"), 30.0), 0.0, gs.DAY_LENGTH + gs.NIGHT_LENGTH - 0.01)
	gs._was_night = gs.is_night()
	# Vehicles first, so the player can be put back in the right one.
	var by_id := {}
	for v in _persistent_vehicles():
		by_id[str(v.name)] = v
	var vlist: Variant = data.get("vehicles", [])
	if vlist is Array:
		for entry: Variant in vlist:
			if not (entry is Dictionary):
				continue
			var e: Dictionary = entry
			var v: Node2D = by_id.get(str(e.get("id", "")), null)
			if v == null:
				continue
			var p := _to_vec(e.get("position"))
			if p.is_finite():
				v.global_position = p
			v.global_rotation = _num(e.get("rotation"), v.global_rotation)
			if v is CharacterBody2D:
				(v as CharacterBody2D).velocity = Vector2.ZERO
			if v.has_method("set_health"):
				v.call("set_health", _num(e.get("hp"), float(v.get("max_hp"))))
	var stations: Variant = world.get("stations", {})
	if stations is Dictionary:
		for node in get_tree().get_nodes_in_group(PERSISTENT_GROUP):
			var key := _node_key(node)
			if (stations as Dictionary).has(key) and node.has_method("apply_save_state"):
				node.call("apply_save_state", (stations as Dictionary)[key])
	apply_saveables(data.get("saveables", {}))
	var player := _player()
	if player != null:
		var want_vehicle: Node2D = null
		if bool(pdata.get("in_vehicle", false)):
			want_vehicle = by_id.get(str(pdata.get("vehicle", "")), null)
		if player.has_method("force_exit_vehicle") and gs.in_vehicle:
			player.call("force_exit_vehicle")
		var pp := _to_vec(pdata.get("position"))
		if pp.is_finite():
			player.global_position = pp
		if pdata.has("facing"):
			player.set("facing_angle", _num(pdata.get("facing"), 0.0))
		if want_vehicle != null and player.has_method("force_enter_vehicle"):
			player.call("force_enter_vehicle", want_vehicle)
	_was_in_vehicle = gs.in_vehicle
	gs.money_changed.emit(gs.money)
	gs.inventory_changed.emit()
	gs.heat_changed.emit(gs.heat)
	gs.wanted_level_changed.emit(gs.wanted_level)
	gs.game_loaded.emit()
	_autosave_timer = 0.0
	_applying = false


# --- Autosave triggers ----------------------------------------------------

func _on_sale_completed(_total: int) -> void:
	autosave("sale")


func _on_vehicle_changed(vehicle: Node2D) -> void:
	var now_in := vehicle != null
	if _was_in_vehicle and not now_in and not _applying:
		autosave("vehicle_exit")
	_was_in_vehicle = now_in


# --- Toast ------------------------------------------------------------------

func _build_toast() -> void:
	_toast_layer = CanvasLayer.new()
	_toast_layer.layer = 6
	_toast_layer.process_mode = Node.PROCESS_MODE_ALWAYS
	add_child(_toast_layer)
	_toast_label = Label.new()
	_toast_label.name = "SaveToast"
	_toast_label.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
	_toast_label.grow_horizontal = Control.GROW_DIRECTION_BEGIN
	_toast_label.grow_vertical = Control.GROW_DIRECTION_BEGIN
	_toast_label.offset_right = -20
	_toast_label.offset_bottom = -96 # above the controls legend
	_toast_label.add_theme_font_size_override("font_size", 14)
	_toast_label.add_theme_color_override("font_color", Color(0.75, 1, 0.75))
	_toast_label.add_theme_color_override("font_outline_color", Color(0, 0, 0, 0.85))
	_toast_label.add_theme_constant_override("outline_size", 4)
	_toast_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_toast_label.modulate.a = 0.0
	_toast_layer.add_child(_toast_label)


func show_toast(text: String) -> void:
	if _toast_label == null:
		return
	_toast_label.text = text
	_toast_label.modulate.a = 1.0
	if _toast_tween != null and _toast_tween.is_valid():
		_toast_tween.kill()
	_toast_tween = _toast_label.create_tween()
	_toast_tween.tween_interval(TOAST_TIME)
	_toast_tween.tween_property(_toast_label, "modulate:a", 0.0, 0.5)


func get_toast_text() -> String:
	return _toast_label.text if _toast_label != null and _toast_label.modulate.a > 0.0 else ""


# --- Helpers ----------------------------------------------------------------

func _game_running() -> bool:
	return is_inside_tree() and _player() != null


func _player() -> Node2D:
	return get_tree().get_first_node_in_group("player") as Node2D


func _persistent_vehicles() -> Array[Node2D]:
	var out: Array[Node2D] = []
	for n in get_tree().get_nodes_in_group("vehicles"):
		if n is Node2D and not n.is_in_group(AI_TRAFFIC_GROUP) and not n.is_queued_for_deletion():
			out.append(n as Node2D)
	return out


func _node_key(node: Node) -> String:
	var parent := node.get_parent()
	return (str(parent.name) + "/" if parent != null else "") + str(node.name)


func _get_upgrades() -> Array:
	if "unlocked_upgrades" in GameState:
		return (GameState.get("unlocked_upgrades") as Array).duplicate()
	return []


func _remove_leftover_tmp() -> void:
	for path: String in [tmp_path(), bak_path() + ".tmp"]:
		if FileAccess.file_exists(path):
			DirAccess.remove_absolute(_abs(path))


static func _vec(v: Vector2) -> Array:
	return [v.x, v.y]


static func _to_vec(raw: Variant) -> Vector2:
	if raw is Array and (raw as Array).size() == 2:
		var a: Array = raw
		var x := _num(a[0], INF)
		var y := _num(a[1], INF)
		return Vector2(x, y)
	return Vector2.INF


static func _num(raw: Variant, fallback: float) -> float:
	if typeof(raw) == TYPE_INT or typeof(raw) == TYPE_FLOAT:
		var f := float(raw)
		return f if is_finite(f) else fallback
	return fallback


static func _merge_ints(target: Dictionary, src: Variant) -> void:
	if not (src is Dictionary):
		return
	for key: Variant in (src as Dictionary).keys():
		target[str(key)] = maxi(int(_num((src as Dictionary)[key], 0.0)), 0)
