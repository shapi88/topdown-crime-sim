extends RefCounted
## Runtime state of one owned weapon: magazine, reserve, fire cooldown and reload progress.
## Frame-rate independent: tick() accumulates delta, so shots/second are the same at 30, 60 or 144 FPS.
## Reloads are atomic: ammo moves from reserve to magazine only when the reload completes;
## cancel_reload() (weapon switch, entering a car, death) never changes the totals.

var id: String
var def: Dictionary
var mag: int = 0
var reserve: int = 0
var cooldown: float = 0.0 # seconds until the next shot is allowed (<= 0: ready)
var reload_left: float = -1.0 # < 0: not reloading
var _trigger_was_down: bool = false


func _init(weapon_id: String, definition: Dictionary, start_mag: int = 0, start_reserve: int = 0) -> void:
	id = weapon_id
	def = definition
	mag = clampi(start_mag, 0, mag_size())
	reserve = clampi(start_reserve, 0, reserve_max())


func is_melee() -> bool:
	return def.get("melee", false) == true


func mag_size() -> int:
	return int(def.get("mag_size", 0))


func reserve_max() -> int:
	return int(def.get("reserve_max", 0))


func fire_interval() -> float:
	return 1.0 / maxf(float(def.get("fire_rate", 1.0)), 0.01)


func is_reloading() -> bool:
	return reload_left >= 0.0


func total_ammo() -> int:
	return mag + reserve


func can_reload() -> bool:
	return not is_melee() and not is_reloading() and mag < mag_size() and reserve > 0


func start_reload() -> bool:
	if not can_reload():
		return false
	reload_left = float(def.get("reload_time", 1.0))
	return true


func cancel_reload() -> void:
	reload_left = -1.0


func _complete_reload() -> void:
	var take := mini(mag_size() - mag, reserve)
	mag += take
	reserve -= take
	reload_left = -1.0


## Adds reserve ammo, capped at reserve_max. Returns how many rounds were taken.
func add_ammo(amount: int) -> int:
	var taken := clampi(reserve_max() - reserve, 0, maxi(amount, 0))
	reserve += taken
	return taken


## Advances timers. trigger_down = fire input held. Returns a Dictionary:
##   shots: shots fired this tick, dry: dry-fire clicks, reloaded: reload completed this tick.
func tick(delta: float, trigger_down: bool) -> Dictionary:
	var out := {"shots": 0, "dry": 0, "reloaded": false}
	if is_reloading():
		reload_left -= delta
		if reload_left <= 0.0:
			_complete_reload()
			out["reloaded"] = true
	var pressed := trigger_down and not _trigger_was_down
	_trigger_was_down = trigger_down
	if cooldown > 0.0:
		cooldown -= delta
	var automatic: bool = def.get("automatic", false) == true
	var wants := pressed or (automatic and trigger_down)
	# Several shots may be due in one long frame (low FPS): fire them all so the rate stays exact.
	while wants and cooldown <= 0.0:
		if is_reloading():
			break
		if not is_melee() and mag <= 0:
			out["dry"] = int(out["dry"]) + 1
			cooldown += fire_interval()
			break
		if not is_melee():
			mag -= 1
		out["shots"] = int(out["shots"]) + 1
		cooldown += fire_interval()
		if not automatic:
			break
	if not trigger_down and cooldown < 0.0:
		cooldown = 0.0 # no banking of shots while idle
	return out


func to_dict() -> Dictionary:
	return {"id": id, "mag": mag, "reserve": reserve}
