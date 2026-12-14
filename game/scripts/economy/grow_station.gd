extends "res://scripts/interactables/interactable.gd"
## Pot rack in Warehouse 4B (docs/design/SYSTEM_ECONOMY_MARKET.md §1.2–1.3): 8 fixed pot slots (2 rows of 4).
## Starts with 2 free pots; bought pots and grow lamps are installed from the inventory on the next interaction.
## One interaction ("tend") does everything that is possible, in this order:
##   1. harvest every ready pot into bulk Dock Weed (6 per plant, 8 if fertilized);
##   2. plant every empty pot that has inputs (1 seed + 1 soil; 1 fertilizer is used automatically if carried);
##   3. pack bulk into doses (1 bulk + 1 baggie → 1 dose) up to the free backpack space.
## Grow time 160 s; fertilizer ×0.75 time and +2 yield; a lamp covers 2 pots with ×0.70 time (multipliers stack).
## Timers are absolute game times (DayClock.now()), stored in the save state, so they never depend on frames.
## SAVE: group "saveable", save_key "grow_station_4b". Group "grow_station" for the shops' fixture limits.
## ART HOOK: pot growth stages and lamp on/off sprites (Art, Sprint 2) — procedural drawing for now.

const EconomyData := preload("res://scripts/economy/economy_data.gd")
const ProductDB := preload("res://scripts/data/product_db.gd")
const SLOT_SPACING := Vector2(30, 34)

signal plant_ready(pot_index: int)

@export var station_key: String = "grow_station_4b"

var save_key: String = ""
var pots_installed: int = 2
var lamps_installed: int = 0
var slots: Array[Dictionary] = [] # {} = empty; else {"planted_at", "duration", "yield", "fertilized", "lamp"}
var bulk: int = 0
var _notified_ready: Dictionary = {}
var _status_label: Label
var _time: float = 0.0


func _ready() -> void:
	save_key = station_key
	if display_name == "":
		display_name = "GROW_STATION_NAME"
	_setup_interactable()
	add_to_group("saveable")
	add_to_group("grow_station")
	reset()
	_make_world_label(get_display_name(), -78.0, Color(0.7, 1, 0.6))
	_status_label = _make_world_label("", 48.0, Color(0.85, 1, 0.85))


func _cfg() -> Dictionary:
	return EconomyData.grow_config()


func max_pots() -> int:
	return int(_cfg().get("max_pots", 8))


func reset() -> void:
	pots_installed = int(_cfg().get("starting_pots", 2))
	lamps_installed = 0
	bulk = 0
	slots.clear()
	for i in max_pots():
		slots.append({})
	_notified_ready.clear()


func _now() -> float:
	return DayClock.now()


# --- Pure rules (unit-tested) ---------------------------------------------

static func grow_duration(cfg: Dictionary, fertilized: bool, lamp: bool) -> float:
	var t := float(cfg.get("base_time_s", 160.0))
	if fertilized:
		t *= float(cfg.get("fertilizer_time_mult", 0.75))
	if lamp:
		t *= float(cfg.get("lamp_time_mult", 0.70))
	return t


static func grow_yield(cfg: Dictionary, fertilized: bool) -> int:
	return int(cfg.get("base_yield", 6)) + (int(cfg.get("fertilizer_yield_bonus", 2)) if fertilized else 0)


# --- State queries --------------------------------------------------------

func installed_count(item_id: String) -> int:
	if item_id == str(_cfg().get("pot_id", "tool_pot")):
		return pots_installed
	if item_id == str(_cfg().get("lamp_id", "tool_grow_lamp")):
		return lamps_installed
	return 0


func lamp_covers(index: int) -> bool:
	return index < lamps_installed * int(_cfg().get("pots_per_lamp", 2))


func is_planted(index: int) -> bool:
	return not slots[index].is_empty()


func progress(index: int) -> float:
	if not is_planted(index):
		return 0.0
	var s: Dictionary = slots[index]
	var duration := maxf(float(s.get("duration", 1.0)), 0.001)
	return clampf((_now() - float(s.get("planted_at", 0.0))) / duration, 0.0, 1.0)


func is_ready(index: int) -> bool:
	return is_planted(index) and progress(index) >= 1.0


func time_left(index: int) -> float:
	if not is_planted(index):
		return 0.0
	var s: Dictionary = slots[index]
	return maxf(float(s.get("planted_at", 0.0)) + float(s.get("duration", 0.0)) - _now(), 0.0)


func ready_count() -> int:
	var n := 0
	for i in pots_installed:
		if is_ready(i):
			n += 1
	return n


func growing_count() -> int:
	var n := 0
	for i in pots_installed:
		if is_planted(i) and not is_ready(i):
			n += 1
	return n


func empty_count() -> int:
	var n := 0
	for i in pots_installed:
		if not is_planted(i):
			n += 1
	return n


func _can_plant_one() -> bool:
	var inputs: Dictionary = EconomyData.section(_cfg(), "inputs")
	for id: String in inputs.keys():
		if GameState.get_material(id) < int(inputs[id]):
			return false
	return true


## Pots that the next interaction can plant (after harvesting and installing bought pots).
func plantable_count() -> int:
	var inputs: Dictionary = EconomyData.section(_cfg(), "inputs")
	var n := empty_count() + ready_count() + _installable(str(_cfg().get("pot_id", "tool_pot")), pots_installed, max_pots())
	for id: String in inputs.keys():
		n = mini(n, floori(float(GameState.get_material(id)) / float(maxi(int(inputs[id]), 1))))
	return maxi(n, 0)


func _installable(item_id: String, installed: int, limit: int) -> int:
	return clampi(GameState.get_material(item_id), 0, maxi(limit - installed, 0))


func packable_count(extra_bulk: int = 0) -> int:
	var baggies := GameState.get_material(str(_cfg().get("packaging_id", "mat_saco")))
	return maxi(mini(mini(bulk + extra_bulk, baggies), GameState.free_carry_space()), 0)


func _ready_yield() -> int:
	var n := 0
	for i in pots_installed:
		if is_ready(i):
			n += int(slots[i].get("yield", 0))
	return n


# --- Actions --------------------------------------------------------------

## Moves bought pots and lamps from the inventory into the rack (max 8 pots, 4 lamps).
func install_fixtures() -> void:
	var pot_id := str(_cfg().get("pot_id", "tool_pot"))
	var lamp_id := str(_cfg().get("lamp_id", "tool_grow_lamp"))
	var pots := _installable(pot_id, pots_installed, max_pots())
	if pots > 0 and GameState.consume_material(pot_id, pots):
		pots_installed += pots
	var lamps := _installable(lamp_id, lamps_installed, int(_cfg().get("max_lamps", 4)))
	if lamps > 0 and GameState.consume_material(lamp_id, lamps):
		lamps_installed += lamps


func harvest() -> int:
	var total := 0
	for i in pots_installed:
		if is_ready(i):
			total += int(slots[i].get("yield", 0))
			slots[i] = {}
			_notified_ready.erase(i)
	bulk += total
	return total


## Plants one pot (consumes the inputs; uses fertilizer when carried). Returns false if it cannot.
func plant(index: int) -> bool:
	if index < 0 or index >= pots_installed or is_planted(index) or not _can_plant_one():
		return false
	var inputs: Dictionary = EconomyData.section(_cfg(), "inputs")
	for id: String in inputs.keys():
		GameState.consume_material(id, int(inputs[id]))
	var fert_id := str(_cfg().get("fertilizer_id", "mat_fertilizer"))
	var fertilized := GameState.consume_material(fert_id, 1)
	var lamp := lamp_covers(index)
	slots[index] = {
		"planted_at": _now(),
		"duration": grow_duration(_cfg(), fertilized, lamp),
		"yield": grow_yield(_cfg(), fertilized),
		"fertilized": fertilized,
		"lamp": lamp,
	}
	return true


func plant_all() -> int:
	var n := 0
	for i in pots_installed:
		if not is_planted(i) and plant(i):
			n += 1
	return n


## Packs bulk into doses (1 bulk + 1 baggie each) up to the free backpack space.
func pack() -> int:
	var n := packable_count()
	if n <= 0:
		return 0
	var product := str(_cfg().get("product", "prod_erva"))
	if not GameState.consume_material(str(_cfg().get("packaging_id", "mat_saco")), n):
		return 0
	var added := GameState.add_product(product, n)
	bulk -= added
	if added < n: # should not happen (space was checked); give the baggies back
		GameState.add_material(str(_cfg().get("packaging_id", "mat_saco")), n - added)
	return added


## The single interaction: install fixtures, harvest, plant, pack.
func tend() -> Dictionary:
	install_fixtures()
	var harvested := harvest()
	var planted := plant_all()
	var packed := pack()
	return {"harvested": harvested, "planted": planted, "packed": packed}


func get_prompt(_player: Node) -> String:
	var key := GameState.key_label("interact")
	var parts: Array[String] = []
	var ready_yield := _ready_yield()
	if ready_yield > 0:
		parts.append(tr("GROW_ACTION_HARVEST") % ready_yield)
	var plantable := plantable_count()
	if plantable > 0:
		parts.append(tr("GROW_ACTION_PLANT") % plantable)
	var packable := packable_count(ready_yield)
	if packable > 0:
		parts.append(tr("GROW_ACTION_PACK") % packable)
	if not parts.is_empty():
		return tr("PROMPT_GROW_TEND") % [key, "  ·  ".join(parts)]
	return status_text()


func status_text() -> String:
	if growing_count() > 0:
		var soonest := INF
		for i in pots_installed:
			if is_planted(i) and not is_ready(i):
				soonest = minf(soonest, time_left(i))
		return tr("GROW_STATUS_GROWING") % [growing_count(), pots_installed, _mmss(soonest)]
	if bulk > 0:
		if GameState.free_carry_space() <= 0:
			return tr("PROMPT_BACKPACK_FULL") % [GameState.carried_total(), GameState.carry_capacity]
		return tr("GROW_STATUS_NEED_BAGGIES") % bulk
	return tr("GROW_STATUS_NEED_INPUTS")


static func _mmss(seconds: float) -> String:
	var s := maxi(ceili(seconds), 0)
	return "%d:%02d" % [s / 60, s % 60]


func interact(_player: Node) -> void:
	var r := tend()
	var parts: Array[String] = []
	var product := ProductDB.display_name(str(_cfg().get("product", "prod_erva")))
	if int(r["harvested"]) > 0:
		parts.append(tr("NOTIF_GROW_HARVESTED") % [int(r["harvested"]), product])
	if int(r["planted"]) > 0:
		parts.append(tr("NOTIF_GROW_PLANTED") % int(r["planted"]))
	if int(r["packed"]) > 0:
		parts.append(tr("NOTIF_GROW_PACKED") % [int(r["packed"]), product])
	if parts.is_empty():
		GameState.push_notification(status_text(), "warning")
	else:
		GameState.push_notification(" · ".join(parts), "money" if int(r["packed"]) > 0 else "info")


# --- Save hooks -----------------------------------------------------------

func get_save_state() -> Dictionary:
	return {
		"pots_installed": pots_installed,
		"lamps_installed": lamps_installed,
		"bulk": bulk,
		"slots": slots.duplicate(true),
	}


func load_save_state(d: Dictionary) -> void:
	reset()
	pots_installed = clampi(int(d.get("pots_installed", pots_installed)), 0, max_pots())
	lamps_installed = clampi(int(d.get("lamps_installed", 0)), 0, int(_cfg().get("max_lamps", 4)))
	bulk = maxi(int(d.get("bulk", 0)), 0)
	var saved: Variant = d.get("slots", [])
	if saved is Array:
		for i in mini((saved as Array).size(), slots.size()):
			var s: Variant = (saved as Array)[i]
			if s is Dictionary and not (s as Dictionary).is_empty():
				var sd: Dictionary = s
				slots[i] = {
					"planted_at": float(sd.get("planted_at", 0.0)),
					"duration": float(sd.get("duration", 160.0)),
					"yield": int(sd.get("yield", 6)),
					"fertilized": bool(sd.get("fertilized", false)),
					"lamp": bool(sd.get("lamp", false)),
				}


# --- World-space display --------------------------------------------------

func _slot_position(i: int) -> Vector2:
	var col := i % 4
	var row := i / 4
	return Vector2((col - 1.5) * SLOT_SPACING.x, (row - 0.5) * SLOT_SPACING.y)


func _process(delta: float) -> void:
	_time += delta
	for i in pots_installed:
		if is_ready(i) and not _notified_ready.has(i):
			_notified_ready[i] = true
			plant_ready.emit(i)
	if growing_count() > 0 or ready_count() > 0 or bulk > 0:
		_status_label.text = status_text() if ready_count() == 0 else tr("GROW_STATUS_READY") % ready_count()
	else:
		_status_label.text = ""
	queue_redraw()


func _draw() -> void:
	var pulse := 0.35 + 0.2 * sin(_time * 3.0)
	draw_rect(Rect2(-68, -46, 136, 84), Color(0, 0, 0, 0.3))
	draw_rect(Rect2(-66, -44, 132, 80), Color(0.3, 0.24, 0.18))
	draw_rect(Rect2(-66, -44, 132, 80), Color(0.5, 1, 0.5, pulse), false, 2.0)
	for i in max_pots():
		var p := _slot_position(i)
		if i >= pots_installed:
			draw_rect(Rect2(p - Vector2(10, 10), Vector2(20, 20)), Color(1, 1, 1, 0.12), false, 1.0)
			continue
		if lamp_covers(i):
			draw_circle(p, 14.0, Color(1, 0.9, 0.4, 0.18))
		draw_rect(Rect2(p - Vector2(10, 8), Vector2(20, 18)), Color(0.55, 0.3, 0.2))
		draw_rect(Rect2(p - Vector2(8, 6), Vector2(16, 6)), Color(0.25, 0.17, 0.1))
		if is_planted(i):
			var g := progress(i)
			var leaf := Color(0.25, 0.6, 0.25).lerp(Color(0.45, 0.95, 0.35), g)
			draw_circle(p + Vector2(0, -4), 3.0 + 6.0 * g, leaf)
			draw_rect(Rect2(p + Vector2(-11, 11), Vector2(22, 4)), Color(0, 0, 0, 0.75))
			draw_rect(Rect2(p + Vector2(-10, 12), Vector2(20.0 * g, 2)), Color(1, 0.85, 0.3) if g >= 1.0 else Color(0.35, 0.9, 0.35))
