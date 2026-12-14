extends Node
## Global state (autoload "GameState"): economy, inventory, police heat (Heat 0–100 + wanted levels 0–3),
## day/night cycle, input map and JSON save/load.
## Numbers follow docs/design/GDD_MVP.md (§2 day/night cycle, §3 economy, §4 wanted system).
## All player-facing text goes through tr() with keys from res://translations/strings.csv.

const SfxLibrary := preload("res://scripts/audio/sfx_library.gd") # utility script, not an audio stream
var ProductDB: GDScript = load("res://scripts/data/product_db.gd")

signal money_changed(amount: int)
signal inventory_changed
signal wanted_level_changed(level: int)
signal heat_changed(value: float)
signal notification_pushed(text: String, kind: String)
signal interaction_prompt_changed(text: String)
signal vehicle_changed(vehicle: Node2D)
signal day_phase_changed(night: bool)
signal game_loaded
signal sale_completed(total: int) # emitted by sale points; SaveManager autosaves on it

const SAVE_PATH := "user://savegame.json"
const SAVE_VERSION := 1
const STARTING_MONEY := 150
# Fictional currency (Producer decision). The "WKC" symbol is provisional until the Game Designer picks the final one;
# changing it here updates the HUD, prompts, toasts and menus.
const CURRENCY_NAME := "Woke Coin"
const CURRENCY_SYMBOL := "WKC"
const THOUSANDS_SEPARATOR := "," # English grouping: 12,500
const DECIMAL_SEPARATOR := "."
const DEFAULT_LOCALE := "en" # forced at startup until there is a language option
const TRANSLATION_LOCALES := ["en", "pt_PT"]
const TRANSLATION_PATH := "res://translations/strings.%s.translation"
var _translations_registered: bool = false
const COMPACT_FROM := 1000000
const DEBT_TARGET := 2500 # debt to Tio Brito (GDD §3.4 / §5.3)
const BASE_CARRY_CAPACITY := 6 # on-foot backpack (upg_mochila_1 -> 12)
const HEAT_MAX := 100.0
## Largest visible world area across supported windows (1280x800 on the Steam Deck). Off-screen spawn checks
## use this rect centred on the camera, never the current viewport, so nothing pops in on any resolution.
const MAX_VIEW_WORLD := Vector2(1280, 800)
# Heat threshold for each wanted level (Sprint 2: 30/60/85, SPRINT2_SCOPE §2 task 9 / GDD §4).
const WANTED_THRESHOLDS := [0.0, 30.0, 60.0, 85.0]
# Cool-down time per level, in seconds (GDD §4.2).
const WANTED_COOLDOWNS := [0.0, 15.0, 30.0, 45.0]
const WANTED_TITLE_KEYS := ["WANTED_TITLE_0", "WANTED_TITLE_1", "WANTED_TITLE_2", "WANTED_TITLE_3"]
const PASSIVE_DECAY_DELAY := 5.0
const PASSIVE_DECAY_RATE := 0.5
const DAY_LENGTH := 300.0 # 5 min of day
const NIGHT_LENGTH := 180.0 # 3 min of night
const DAY_NIGHT_RAMP := 20.0
const NIGHT_SALE_BONUS := 0.2 # +20% at night
const KEY_LABELS := {
	"interact": ["E", "X"],
	"enter_exit_vehicle": ["F", "Y"],
	"handbrake": ["KEY_SPACE", "RB"],
	"reset_vehicle": ["R", "Select"],
	"pause": ["Esc", "Start"],
}

var money: int = STARTING_MONEY
var raw_materials: Dictionary = {}
var product_stock: Dictionary = {}
var carry_capacity: int = BASE_CARRY_CAPACITY
var heat: float = 0.0
var wanted_level: int = 0
var in_vehicle: bool = false
var active_vehicle: Node2D = null
var current_district: String = "Docas Velhas"
var day_count: int = 1
var day_time: float = 30.0
var using_gamepad: bool = false
var unlocked_upgrades: Array[String] = [] # upgrade ids (saved by SaveManager)

var _time_since_heat: float = 999.0
var _was_night: bool = false
var _prompt_text: String = ""


var _quitting: bool = false
const AUDIO_RELEASE_WAIT_MS := 250 # real time for the audio server to release stopped playbacks


func _ready() -> void:
	# Translations are registered at runtime instead of through locale/translations in project.godot:
	# on a fresh clone the generated .translation files do not exist yet when project.godot is loaded,
	# which logged "Cannot open file ... strings.*.translation" on the first import.
	register_translations()
	# English is forced until there is a language option (PT-PT stays available in strings.csv).
	TranslationServer.set_locale(DEFAULT_LOCALE)
	# We handle the window close ourselves to stop all sounds before quitting
	# (avoids "resources still in use at exit" with AudioStreamWAV).
	get_tree().auto_accept_quit = false
	_register_input_actions()
	reset_state()


## Loads res://translations/strings.<locale>.translation for each supported locale and adds it to the
## TranslationServer. Safe to call more than once: it only runs the registration once.
func register_translations() -> void:
	if _translations_registered:
		return
	_translations_registered = true
	var loaded := TranslationServer.get_loaded_locales()
	for locale: String in TRANSLATION_LOCALES:
		var path := TRANSLATION_PATH % locale
		if not ResourceLoader.exists(path):
			continue # missing translation: the fallback locale ("en") or the raw key is shown instead
		var res: Resource = load(path)
		if not (res is Translation):
			continue
		var translation := res as Translation
		if locale in loaded:
			continue # already registered (e.g. by a project setting)
		TranslationServer.add_translation(translation)
		loaded = TranslationServer.get_loaded_locales()


func reset_state() -> void:
	money = STARTING_MONEY
	raw_materials = ProductDB.empty_material_dict()
	_add_starting_kit()
	product_stock = ProductDB.empty_product_dict()
	carry_capacity = BASE_CARRY_CAPACITY
	unlocked_upgrades = []
	heat = 0.0
	wanted_level = 0
	day_count = 1
	day_time = 30.0
	_time_since_heat = 999.0
	_was_night = is_night()
	money_changed.emit(money)
	inventory_changed.emit()
	heat_changed.emit(heat)
	wanted_level_changed.emit(wanted_level)


## Sprint 2 starting kit from res://data/materials.json (e.g. 2 bags of soil; the 2 free pots live in the grow station).
func _add_starting_kit() -> void:
	var economy_data: GDScript = load("res://scripts/economy/economy_data.gd")
	var kit: Dictionary = economy_data.call("starting_kit")
	for id: String in kit.keys():
		raw_materials[id] = int(raw_materials.get(id, 0)) + int(kit[id])


func _process(delta: float) -> void:
	_update_day_night(delta)
	_update_heat(delta)


func _input(event: InputEvent) -> void:
	if event is InputEventJoypadButton:
		using_gamepad = true
	elif event is InputEventJoypadMotion and absf((event as InputEventJoypadMotion).axis_value) > 0.5:
		using_gamepad = true
	elif event is InputEventKey or event is InputEventMouseButton:
		using_gamepad = false


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("quick_save"):
		save_game()
	elif event.is_action_pressed("quick_load"):
		load_game()


# --- Money ----------------------------------------------------------------

func _group_thousands(value: int) -> String:
	# The separator is applied manually because Godot has no built-in locale-aware number grouping.
	var negative := value < 0
	var digits := str(absi(value))
	var out := ""
	var count := 0
	for i in range(digits.length() - 1, -1, -1):
		out = digits[i] + out
		count += 1
		if count % 3 == 0 and i > 0:
			out = THOUSANDS_SEPARATOR + out
	return ("-" + out) if negative else out


## Short form for the HUD: "150 WKC", "12,500 WKC", "1.5 M WKC" (from 1,000,000 upwards).
func format_money(amount: int) -> String:
	if absi(amount) >= COMPACT_FROM:
		var millions := float(amount) / float(COMPACT_FROM)
		var text: String
		if is_equal_approx(millions, roundf(millions)) or absf(millions) >= 100.0:
			text = _group_thousands(roundi(millions))
		else:
			text = ("%.1f" % millions).replace(".", DECIMAL_SEPARATOR)
		return "%s M %s" % [text, CURRENCY_SYMBOL]
	return "%s %s" % [_group_thousands(amount), CURRENCY_SYMBOL]


## Long form for menus and dialogs: "150 Woke Coin", "12,500 Woke Coin", "1.5 M Woke Coin".
func format_money_long(amount: int) -> String:
	return format_money(amount).trim_suffix(" " + CURRENCY_SYMBOL) + " " + CURRENCY_NAME


func add_money(amount: int) -> void:
	money = maxi(money + amount, 0)
	money_changed.emit(money)


func can_afford(amount: int) -> bool:
	return money >= amount


func spend_money(amount: int) -> bool:
	if money < amount:
		return false
	money -= amount
	money_changed.emit(money)
	return true


# --- Inventory ------------------------------------------------------------

func get_product(id: String) -> int:
	return int(product_stock.get(id, 0))


func carried_total() -> int:
	var total := 0
	for id: String in product_stock.keys():
		total += int(product_stock[id])
	return total


func free_carry_space() -> int:
	return maxi(carry_capacity - carried_total(), 0)


## Adds product respecting the carry capacity; returns how many units were actually added.
func add_product(id: String, amount: int) -> int:
	var added := mini(amount, free_carry_space())
	if added <= 0:
		return 0
	product_stock[id] = get_product(id) + added
	inventory_changed.emit()
	return added


func remove_product(id: String, amount: int) -> int:
	var removed := mini(amount, get_product(id))
	if removed <= 0:
		return 0
	product_stock[id] = get_product(id) - removed
	inventory_changed.emit()
	return removed


func get_material(id: String) -> int:
	return int(raw_materials.get(id, 0))


func add_material(id: String, amount: int) -> void:
	raw_materials[id] = get_material(id) + amount
	inventory_changed.emit()


func consume_material(id: String, amount: int) -> bool:
	if get_material(id) < amount:
		return false
	raw_materials[id] = get_material(id) - amount
	inventory_changed.emit()
	return true


# --- Wanted system (Heat + levels) ---------------------------------------

func add_heat(amount: float, reason: String = "") -> void:
	if amount <= 0.0:
		return
	heat = clampf(heat + amount, 0.0, HEAT_MAX)
	_time_since_heat = 0.0
	heat_changed.emit(heat)
	_recompute_wanted_level(reason)


## Guarantees a minimum level (e.g. restricted zone -> immediate Level 2, GDD §4.1).
func force_min_wanted_level(level: int, reason: String = "") -> void:
	var target := clampi(level, 0, 3)
	_time_since_heat = 0.0
	var threshold := float(WANTED_THRESHOLDS[target])
	if heat < threshold:
		heat = threshold
		heat_changed.emit(heat)
	_recompute_wanted_level(reason)


func wanted_title(level: int) -> String:
	return tr(str(WANTED_TITLE_KEYS[clampi(level, 0, 3)]))


func is_cooling_down() -> bool:
	return wanted_level > 0 and _time_since_heat > 2.0


func cooldown_remaining() -> float:
	if wanted_level <= 0:
		return 0.0
	return maxf(float(WANTED_COOLDOWNS[wanted_level]) - _time_since_heat, 0.0)


func _level_for_heat(value: float) -> int:
	for i in range(WANTED_THRESHOLDS.size() - 1, 0, -1):
		if value >= float(WANTED_THRESHOLDS[i]):
			return i
	return 0


func _update_heat(delta: float) -> void:
	_time_since_heat += delta
	if wanted_level > 0:
		# Sprint 1: there is no police line of sight yet, so the cool-down counts
		# from the last incident. AI HOOK: pause this timer while a patrol can see the player.
		if _time_since_heat >= float(WANTED_COOLDOWNS[wanted_level]):
			var ceiling := float(WANTED_THRESHOLDS[wanted_level]) - 10.0
			heat = maxf(minf(heat, ceiling), 0.0)
			_time_since_heat = 0.0
			heat_changed.emit(heat)
			_recompute_wanted_level()
	elif heat > 0.0 and _time_since_heat >= PASSIVE_DECAY_DELAY:
		heat = maxf(heat - PASSIVE_DECAY_RATE * delta, 0.0)
		heat_changed.emit(heat)


func _recompute_wanted_level(reason: String = "") -> void:
	var new_level := _level_for_heat(heat)
	if new_level == wanted_level:
		return
	var went_up := new_level > wanted_level
	wanted_level = new_level
	wanted_level_changed.emit(wanted_level)
	# AUDIO HOOK: siren / stinger at res://assets/audio/sfx/wanted_up.wav
	if went_up:
		var msg := tr("NOTIF_WANTED_UP") % [wanted_level, wanted_title(wanted_level)]
		if reason != "":
			msg = reason + " " + msg
		push_notification(msg, "police")
	elif wanted_level == 0:
		push_notification(tr("NOTIF_WANTED_CLEARED"), "info")
	else:
		push_notification(tr("NOTIF_WANTED_DOWN") % [wanted_level, wanted_title(wanted_level)], "info")


# --- Day / night ----------------------------------------------------------

func is_night() -> bool:
	return day_time >= DAY_LENGTH


func sale_multiplier() -> float:
	return 1.0 + NIGHT_SALE_BONUS if is_night() else 1.0


## 0 = full day, 1 = full night (with smooth transitions).
func night_factor() -> float:
	var t := day_time
	if t < DAY_NIGHT_RAMP:
		return 1.0 - t / DAY_NIGHT_RAMP
	if t < DAY_LENGTH - DAY_NIGHT_RAMP:
		return 0.0
	if t < DAY_LENGTH:
		return (t - (DAY_LENGTH - DAY_NIGHT_RAMP)) / DAY_NIGHT_RAMP
	return 1.0


func clock_string() -> String:
	var minutes: float
	if is_night():
		minutes = 20.0 * 60.0 + (day_time - DAY_LENGTH) / NIGHT_LENGTH * 10.0 * 60.0
	else:
		minutes = 6.0 * 60.0 + day_time / DAY_LENGTH * 14.0 * 60.0
	var m := int(minutes) % 1440
	return "%02d:%02d" % [floori(m / 60.0), m % 60]


func _update_day_night(delta: float) -> void:
	day_time += delta
	if day_time >= DAY_LENGTH + NIGHT_LENGTH:
		day_time -= DAY_LENGTH + NIGHT_LENGTH
		day_count += 1
	var night := is_night()
	if night != _was_night:
		_was_night = night
		day_phase_changed.emit(night)
		if night:
			push_notification(tr("NOTIF_NIGHT_FALLS"), "info")
		else:
			push_notification(tr("NOTIF_DAWN"), "info")


# --- UI / player state ---------------------------------------------------

func set_interaction_prompt(text: String) -> void:
	if text == _prompt_text:
		return
	_prompt_text = text
	interaction_prompt_changed.emit(text)


func push_notification(text: String, kind: String = "info") -> void:
	notification_pushed.emit(text, kind)


func set_active_vehicle(vehicle: Node2D) -> void:
	active_vehicle = vehicle
	in_vehicle = vehicle != null
	vehicle_changed.emit(vehicle)


func key_label(action: String) -> String:
	if not KEY_LABELS.has(action):
		return action
	var pair: Array = KEY_LABELS[action]
	return tr(str(pair[1] if using_gamepad else pair[0])) # tr() leaves plain key names ("E", "RB") untouched


# --- Save / Load (JSON skeleton) -----------------------------------------
# STEAM HOOK: point SAVE_PATH at the folder synced by Steam Cloud (Auto-Cloud).

func save_game() -> bool:
	# Sprint 2: the atomic save system lives in the SaveManager autoload.
	var manager := get_node_or_null("/root/SaveManager")
	if manager != null:
		return bool(manager.call("save_game", "manual"))
	var data := {
		"version": SAVE_VERSION,
		"money": money,
		"raw_materials": raw_materials,
		"product_stock": product_stock,
		"carry_capacity": carry_capacity,
		"heat": heat,
		"day_count": day_count,
		"day_time": day_time,
		"district": current_district,
	}
	var player := get_tree().get_first_node_in_group("player") as Node2D
	if player != null and not in_vehicle:
		data["player_position"] = [player.global_position.x, player.global_position.y]
	var file := FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	if file == null:
		push_notification(tr("NOTIF_SAVE_ERROR") % error_string(FileAccess.get_open_error()), "warning")
		return false
	file.store_string(JSON.stringify(data, "\t"))
	file.close()
	push_notification(tr("NOTIF_SAVED"), "info")
	return true


func load_game() -> bool:
	var manager := get_node_or_null("/root/SaveManager")
	if manager != null:
		return bool(manager.call("load_game", true))
	if not FileAccess.file_exists(SAVE_PATH):
		push_notification(tr("NOTIF_NO_SAVE"), "warning")
		return false
	var parsed: Variant = JSON.parse_string(FileAccess.get_file_as_string(SAVE_PATH))
	if typeof(parsed) != TYPE_DICTIONARY:
		push_notification(tr("NOTIF_SAVE_CORRUPT"), "warning")
		return false
	var data: Dictionary = parsed
	money = int(data.get("money", STARTING_MONEY))
	carry_capacity = int(data.get("carry_capacity", BASE_CARRY_CAPACITY))
	raw_materials = ProductDB.empty_material_dict()
	var mats: Variant = data.get("raw_materials", {})
	if mats is Dictionary:
		var mats_dict: Dictionary = mats
		for id: String in mats_dict.keys():
			raw_materials[id] = int(mats_dict[id])
	product_stock = ProductDB.empty_product_dict()
	var stock: Variant = data.get("product_stock", {})
	if stock is Dictionary:
		var stock_dict: Dictionary = stock
		for id: String in stock_dict.keys():
			product_stock[id] = int(stock_dict[id])
	heat = clampf(float(data.get("heat", 0.0)), 0.0, HEAT_MAX)
	day_count = int(data.get("day_count", 1))
	day_time = float(data.get("day_time", 30.0))
	_time_since_heat = 0.0
	_was_night = is_night()
	var pos: Variant = data.get("player_position", null)
	if pos is Array and not in_vehicle:
		var pos_arr: Array = pos
		var player := get_tree().get_first_node_in_group("player") as Node2D
		if player != null and pos_arr.size() == 2:
			player.global_position = Vector2(float(pos_arr[0]), float(pos_arr[1]))
	wanted_level = _level_for_heat(heat)
	money_changed.emit(money)
	inventory_changed.emit()
	heat_changed.emit(heat)
	wanted_level_changed.emit(wanted_level)
	game_loaded.emit()
	push_notification(tr("NOTIF_LOADED"), "info")
	return true


# --- Input (registered at runtime; keyboard + gamepad) -------------------

func _register_input_actions() -> void:
	_add_action("move_up", [KEY_W, KEY_UP], [JOY_BUTTON_DPAD_UP], [[JOY_AXIS_LEFT_Y, -1.0]])
	_add_action("move_down", [KEY_S, KEY_DOWN], [JOY_BUTTON_DPAD_DOWN], [[JOY_AXIS_LEFT_Y, 1.0]])
	_add_action("move_left", [KEY_A, KEY_LEFT], [JOY_BUTTON_DPAD_LEFT], [[JOY_AXIS_LEFT_X, -1.0]])
	_add_action("move_right", [KEY_D, KEY_RIGHT], [JOY_BUTTON_DPAD_RIGHT], [[JOY_AXIS_LEFT_X, 1.0]])
	_add_action("accelerate", [KEY_W, KEY_UP], [JOY_BUTTON_A], [[JOY_AXIS_TRIGGER_RIGHT, 1.0]])
	_add_action("brake", [KEY_S, KEY_DOWN], [JOY_BUTTON_B], [[JOY_AXIS_TRIGGER_LEFT, 1.0]])
	_add_action("handbrake", [KEY_SPACE], [JOY_BUTTON_RIGHT_SHOULDER], [])
	_add_action("interact", [KEY_E], [JOY_BUTTON_X], [])
	_add_action("enter_exit_vehicle", [KEY_F], [JOY_BUTTON_Y], [])
	_add_action("reset_vehicle", [KEY_R], [JOY_BUTTON_BACK], [])
	_add_action("pause", [KEY_ESCAPE], [JOY_BUTTON_START], [])
	_add_action("quick_save", [KEY_F5], [], [])
	_add_action("quick_load", [KEY_F9], [], [])


func _add_action(action: String, keys: Array, buttons: Array, axes: Array) -> void:
	if InputMap.has_action(action):
		return # respect mappings already defined (project.godot / future remapping)
	InputMap.add_action(action, 0.2)
	for key: int in keys:
		var ev := InputEventKey.new()
		ev.physical_keycode = key as Key
		InputMap.action_add_event(action, ev)
	for button: int in buttons:
		var jb := InputEventJoypadButton.new()
		jb.device = -1
		jb.button_index = button as JoyButton
		InputMap.action_add_event(action, jb)
	for axis_def: Array in axes:
		var jm := InputEventJoypadMotion.new()
		jm.device = -1
		jm.axis = int(axis_def[0]) as JoyAxis
		jm.axis_value = float(axis_def[1])
		InputMap.action_add_event(action, jm)


func _notification(what: int) -> void:
	if what == NOTIFICATION_WM_CLOSE_REQUEST:
		request_quit()


## The only way out of the game: stops the SFX, waits ~250 ms of real time (so the audio server releases the playbacks) and quits.
func request_quit(exit_code: int = 0) -> void:
	if _quitting:
		return
	_quitting = true
	var tree := get_tree()
	tree.paused = false # the awaits must run even while the game is paused
	var manager := get_node_or_null("/root/SaveManager")
	if manager != null:
		manager.call("save_on_quit") # clean quit: always save (ignores the autosave throttle)
	SfxLibrary.stop_all(tree)
	var deadline := Time.get_ticks_msec() + AUDIO_RELEASE_WAIT_MS
	while Time.get_ticks_msec() < deadline:
		await tree.process_frame
	tree.quit(exit_code)

func _exit_tree() -> void:
	SfxLibrary.stop_all(get_tree())
