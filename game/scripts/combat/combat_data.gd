extends RefCounted
## Data-driven combat values: res://data/weapons.json and res://data/combat.json (both exported via the
## presets' include_filter "*.json"). Parsed once and cached; a missing or broken file falls back to the
## built-in defaults below (with a warning, never an error), so the game always runs.

const WEAPONS_PATH := "res://data/weapons.json"
const COMBAT_PATH := "res://data/combat.json"

static var _weapons: Dictionary = {}
static var _order: Array = []
static var _loadout: Dictionary = {}
static var _combat: Dictionary = {}
static var _loaded: bool = false
static var source_ok: Dictionary = {} # which files were read (tests / exported-build check)

const DEFAULT_WEAPONS := {
	"wpn_fists": {"enabled": true, "name_key": "WPN_FISTS", "melee": true, "always_owned": true, "damage": 10, "pellets": 1, "fire_rate": 2.5, "automatic": false, "mag_size": 0, "reserve_max": 0, "reload_time": 0.0, "spread": 0.0, "projectile_speed": 0, "range": 34, "icon_frame": 0, "price": 0, "sfx": {"fire": "sfx_fist_swing", "hit": "sfx_fist_punch"}},
	"wpn_pistol": {"enabled": true, "name_key": "WPN_PISTOL", "melee": false, "damage": 25, "pellets": 1, "fire_rate": 3.0, "automatic": false, "mag_size": 12, "reserve_max": 72, "reload_time": 1.2, "spread": 3.0, "projectile_speed": 1400, "range": 600, "icon_frame": 1, "price": 600, "sfx": {"fire": "sfx_pistol_shot"}},
}


static func ensure_loaded() -> void:
	if _loaded:
		return
	_loaded = true
	var w := _read_json(WEAPONS_PATH)
	source_ok["weapons"] = not w.is_empty()
	_weapons = w.get("weapons", DEFAULT_WEAPONS)
	_order = w.get("order", ["wpn_fists", "wpn_pistol"])
	_loadout = w.get("starting_loadout", {"wpn_fists": {"mag": 0, "reserve": 0}, "wpn_pistol": {"mag": 12, "reserve": 0}})
	_combat = _read_json(COMBAT_PATH)
	source_ok["combat"] = not _combat.is_empty()


static func reload() -> void:
	_loaded = false
	ensure_loaded()


static func _read_json(path: String) -> Dictionary:
	if not FileAccess.file_exists(path):
		push_warning("combat data missing: %s (using defaults)" % path)
		return {}
	var parser := JSON.new()
	if parser.parse(FileAccess.get_file_as_string(path)) != OK or not (parser.data is Dictionary):
		push_warning("combat data unreadable: %s (using defaults)" % path)
		return {}
	return parser.data


## Weapon definition (null-safe: {} if unknown or disabled).
static func weapon(id: String) -> Dictionary:
	ensure_loaded()
	var d: Dictionary = _weapons.get(id, {})
	if d.is_empty() or d.get("enabled", true) != true:
		return {}
	return d


## Enabled weapon ids in switching order.
static func weapon_order() -> Array:
	ensure_loaded()
	var out: Array = []
	for id in _order:
		if not weapon(str(id)).is_empty():
			out.append(str(id))
	return out


static func starting_loadout() -> Dictionary:
	ensure_loaded()
	return _loadout


## Nested lookup in combat.json, e.g. value("death.hospital_bill", 150).
static func value(path: String, fallback: Variant) -> Variant:
	ensure_loaded()
	var cur: Variant = _combat
	for part in path.split("."):
		if cur is Dictionary and (cur as Dictionary).has(part):
			cur = cur[part]
		else:
			return fallback
	return cur


static func num(path: String, fallback: float) -> float:
	var v: Variant = value(path, fallback)
	return float(v) if (v is float or v is int) else fallback
