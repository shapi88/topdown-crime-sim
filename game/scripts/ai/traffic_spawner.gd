extends Node2D
## Traffic and pedestrian spawner for Docas Velhas (node "Traffic" in main.tscn).
## - Builds the lane graph (cars) and the sidewalk NavigationRegion2D (pedestrians, navigation layer 1).
## - Pools pedestrians (max_pedestrians) and civilian cars (max_cars); spawns them just off-screen around the
##   camera on sidewalk points / lane samples, never inside the view, and recycles them beyond the active radius.
## - Staggers NavigationAgent2D path requests (path_requests_per_frame).
## - Junction reservations so cars yield at junctions and the roundabout.
## - Traffic audio: ambience bed by density and engine loops on the nearest civilian cars (max 6).

const LaneGraph := preload("res://scripts/ai/lane_graph.gd")
const DistrictNav := preload("res://scripts/ai/district_nav.gd")
const ArtLibrary := preload("res://scripts/art/art_library.gd")
const SfxLibrary := preload("res://scripts/audio/sfx_library.gd")
const PEDESTRIAN_SCENE := preload("res://scenes/entities/pedestrian.tscn")
const CAR_SCENE := preload("res://scenes/entities/civilian_car.tscn")

const CAR_COLORS: Array[Color] = [Color(0.2, 0.5, 0.55), Color(0.7, 0.72, 0.74), Color(0.3, 0.5, 0.3), Color(0.55, 0.15, 0.15), Color(0.2, 0.25, 0.5), Color(0.85, 0.75, 0.3), Color(0.15, 0.15, 0.17)]
const MAX_ENGINES := 6
const AMB_DB_MIN := -18.0
const AMB_DB_MAX := -6.0

signal spawned(node: Node2D, pos: Vector2, view: Rect2)

@export var max_pedestrians: int = 40
@export var max_cars: int = 16
@export var spawn_margin: float = 48.0 ## distance outside the view where spawning starts
@export var spawn_band: float = 420.0 ## spawn up to this far outside the view
@export var despawn_extra: float = 650.0 ## recycle beyond the view half-diagonal + this
@export var path_requests_per_frame: int = 3
@export var spawn_interval: float = 0.12
@export var traffic_enabled: bool = true

var lanes: RefCounted = LaneGraph.new()
var nav: RefCounted = DistrictNav.new()
var nav_region: NavigationRegion2D
var vehicle_cache: Array[Node2D] = [] # every active vehicle (for pedestrian hit checks)
var active_peds: Array[Node2D] = []
var active_cars: Array[Node2D] = []
var path_requests_last_frame: int = 0
var spawn_log_on_screen: int = 0 # spawns that landed inside the view (must stay 0)

var _ped_pool: Array[Node2D] = []
var _car_pool: Array[Node2D] = []
var _path_queue: Array[Node2D] = []
var _spawn_timer: float = 0.0
var _junction_occupants: Dictionary = {} # junction id -> {car: entry node}
var _audio_timer: float = 0.0
var _ambience: AudioStreamPlayer = null
var _peds_root: Node2D
var _cars_root: Node2D


func _ready() -> void:
	add_to_group("traffic_spawner")
	lanes.call("build")
	var district := get_tree().get_first_node_in_group("district")
	if district == null:
		district = get_parent().get_node_or_null("DocasVelhas")
	nav_region = NavigationRegion2D.new()
	nav_region.name = "SidewalkNav"
	nav_region.navigation_layers = 1
	if district != null:
		nav_region.navigation_polygon = nav.call("build_polygon", district, lanes)
	add_child(nav_region)
	_peds_root = Node2D.new()
	_peds_root.name = "Pedestrians"
	_peds_root.z_index = 1
	add_child(_peds_root)
	_cars_root = Node2D.new()
	_cars_root.name = "Cars"
	_cars_root.z_index = 2
	add_child(_cars_root)
	for i in max_pedestrians:
		var p := PEDESTRIAN_SCENE.instantiate() as Node2D
		_peds_root.add_child(p)
		_ped_pool.append(p)
	for i in max_cars:
		var c := _make_car(i)
		_cars_root.add_child(c)
		c.call("pool_disable")
		_car_pool.append(c)
	_ambience = SfxLibrary.make_loop_player(SfxLibrary.AMB_TRAFFIC_LOOP, SfxLibrary.BUS_AMBIENCE)
	if _ambience != null:
		_ambience.volume_db = -60.0
		add_child(_ambience)
		_ambience.play()


func _make_car(i: int) -> Node2D:
	var c := CAR_SCENE.instantiate() as Node2D
	var roll := i % 8
	if roll == 6 and ArtLibrary.exists(ArtLibrary.CAR_TAXI):
		c.set("sprite_path", ArtLibrary.CAR_TAXI)
		c.set("vehicle_name", "VEHICLE_TAXI")
	elif roll == 7 and ArtLibrary.exists(ArtLibrary.VAN_WHALE):
		c.set("sprite_path", ArtLibrary.VAN_WHALE)
		c.set("vehicle_name", "VEHICLE_VAN_BALEIA")
		c.set("body_size", Vector2(76, 30))
		c.set("max_hp", 160.0)
		c.set("mass_factor", 1.6)
	elif ArtLibrary.exists(ArtLibrary.CAR_CIVILIAN):
		c.set("sprite_path", ArtLibrary.CAR_CIVILIAN)
		c.set("sprite_vframes", 3)
		c.set("sprite_row", randi() % 3)
	else:
		c.set("use_sprite", false) # procedural fallback: recoloured sedan
		c.set("body_color", CAR_COLORS[randi() % CAR_COLORS.size()])
	return c


# --- Main loop ----------------------------------------------------------------

func _physics_process(delta: float) -> void:
	_refresh_vehicle_cache()
	# Staggered path requests: only a few NavigationAgent2D targets are set per physics frame.
	path_requests_last_frame = 0
	while path_requests_last_frame < path_requests_per_frame and not _path_queue.is_empty():
		var ped: Node2D = _path_queue.pop_front()
		if is_instance_valid(ped) and bool(ped.call("is_active")):
			ped.call("apply_new_target")
			path_requests_last_frame += 1
	if not traffic_enabled:
		return
	_spawn_timer -= delta
	if _spawn_timer <= 0.0:
		_spawn_timer = spawn_interval
		_despawn_far()
		_try_spawn()
	_audio_timer -= delta
	if _audio_timer <= 0.0:
		_audio_timer = 0.25
		_update_audio()


func _refresh_vehicle_cache() -> void:
	vehicle_cache.clear()
	for v in get_tree().get_nodes_in_group("vehicles"):
		if v is CharacterBody2D and (v as Node2D).visible and (v as CharacterBody2D).collision_layer != 0:
			vehicle_cache.append(v as Node2D)


## Largest possible view (GameState.MAX_VIEW_WORLD, 1280x800 world px) centred on the camera. Independent of
## the current viewport / window, so spawns are off-screen at every resolution.
func view_rect() -> Rect2:
	var cam := get_viewport().get_camera_2d()
	var size: Vector2 = GameState.MAX_VIEW_WORLD
	if cam == null:
		return Rect2(Vector2.ZERO, size)
	return Rect2(cam.get_screen_center_position() - size * 0.5, size)


## Actual visible world rect (rendering / audio only; never used for spawn decisions).
func actual_view_rect() -> Rect2:
	var cam := get_viewport().get_camera_2d()
	var vp := get_viewport().get_visible_rect().size
	if cam == null:
		return Rect2(Vector2.ZERO, vp)
	var size := vp / cam.zoom
	return Rect2(cam.get_screen_center_position() - size * 0.5, size)


func _despawn_far() -> void:
	var view := view_rect()
	var center := view.get_center()
	var radius := view.size.length() * 0.5 + despawn_extra
	var visible_area := view.grow(64.0)
	for p in active_peds.duplicate():
		if p.global_position.distance_to(center) > radius and not visible_area.has_point(p.global_position):
			recycle_pedestrian(p)
	for c in active_cars.duplicate():
		var far: bool = c.global_position.distance_to(center) > radius and not visible_area.has_point(c.global_position)
		var dead: bool = bool(c.call("is_destroyed")) and not visible_area.has_point(c.global_position)
		if far or dead:
			recycle_car(c)
	# Abandoned carjacked cars disappear once far away (the player is not in them).
	for c in get_tree().get_nodes_in_group("hijacked"):
		if not bool(c.get("occupied")) and (c as Node2D).global_position.distance_to(center) > radius:
			c.remove_from_group("hijacked")
			c.add_to_group("ai_traffic")
			recycle_car(c as Node2D)


func _try_spawn() -> void:
	var view := view_rect()
	var inner := view.grow(spawn_margin)
	var outer := view.grow(spawn_margin + spawn_band)
	var sidewalks: PackedVector2Array = nav.get("sidewalk_points")
	if active_peds.size() < max_pedestrians and not _ped_pool.is_empty() and sidewalks.size() > 0:
		for _try in 10:
			var p := sidewalks[randi() % sidewalks.size()]
			if inner.has_point(p) or not outer.has_point(p):
				continue
			_spawn_pedestrian(p, view)
			break
	if active_cars.size() < max_cars and not _car_pool.is_empty():
		var samples: Array = lanes.get("samples")
		for _try in 12:
			var s: Dictionary = samples[randi() % samples.size()]
			var p: Vector2 = s["pos"]
			if inner.grow(40.0).has_point(p) or not outer.has_point(p) or not _space_free(p, 70.0):
				continue
			_spawn_car(s, view)
			break


func _space_free(p: Vector2, radius: float) -> bool:
	for v in vehicle_cache:
		if v.global_position.distance_squared_to(p) < radius * radius:
			return false
	var player := get_tree().get_first_node_in_group("player") as Node2D
	return player == null or player.global_position.distance_squared_to(p) > radius * radius


func _spawn_pedestrian(p: Vector2, view: Rect2) -> Node2D:
	var ped: Node2D = _ped_pool.pop_back()
	ped.call("activate", p, self)
	active_peds.append(ped)
	if view.has_point(p):
		spawn_log_on_screen += 1
	spawned.emit(ped, p, view)
	return ped


func _spawn_car(s: Dictionary, view: Rect2) -> Node2D:
	var car: Node2D = _car_pool.pop_back()
	var p: Vector2 = s["pos"]
	var dir: Vector2 = s["dir"]
	car.call("pool_enable", p, dir.angle())
	var driver := car.get_node("AIDriver")
	if not bool(driver.call("activate", self, lanes, int(s["next"]))):
		car.call("pool_disable")
		_car_pool.append(car)
		return null
	active_cars.append(car)
	if view.has_point(p):
		spawn_log_on_screen += 1
	spawned.emit(car, p, view)
	return car


func recycle_pedestrian(p: Node2D) -> void:
	p.call("deactivate")
	active_peds.erase(p)
	_path_queue.erase(p)
	if not _ped_pool.has(p):
		_ped_pool.append(p)


func recycle_car(c: Node2D) -> void:
	if bool(c.get("occupied")):
		return
	var driver := c.get_node_or_null("AIDriver")
	if driver != null:
		driver.call("deactivate")
	c.call("pool_disable")
	active_cars.erase(c)
	if not _car_pool.has(c) and c.is_in_group("ai_traffic"):
		_car_pool.append(c)


func report_stuck(car: Node2D) -> void:
	# A car stuck for a long time is recycled once it is off-screen.
	if not view_rect().grow(64.0).has_point(car.global_position):
		recycle_car(car)


## The carjacked driver gets out and runs (reuses a pooled pedestrian, or the farthest active one).
func spawn_fleeing_driver(pos: Vector2, threat: Vector2) -> Node2D:
	var ped: Node2D = null
	if not _ped_pool.is_empty():
		ped = _ped_pool.pop_back()
	else:
		var center := view_rect().get_center()
		var best := -1.0
		for p in active_peds:
			var d := p.global_position.distance_to(center)
			if d > best:
				best = d
				ped = p
		active_peds.erase(ped)
		ped.call("deactivate")
	ped.call("activate", pos, self)
	active_peds.append(ped)
	ped.call("flee_from", threat, 5.0)
	return ped


func random_sidewalk_point(near: Vector2 = Vector2.INF) -> Vector2:
	var pts: PackedVector2Array = nav.get("sidewalk_points")
	if pts.is_empty():
		return near
	if near.is_finite():
		for _i in 16: # prefer targets within a few blocks
			var p := pts[randi() % pts.size()]
			if p.distance_to(near) < 450.0:
				return p
	return pts[randi() % pts.size()]


func request_path(ped: Node2D) -> void:
	if not _path_queue.has(ped):
		_path_queue.append(ped)


# --- Junctions ----------------------------------------------------------------

## A car asks to enter a junction from an entry node. Normal junction: granted if it is empty or every car
## inside came from the same entry (followers). Roundabout: granted unless a car on the ring is close to
## the joining point. Stale reservations are cleaned up.
func junction_request(jid: int, car: Node2D, entry_id: int) -> bool:
	var occ: Dictionary = _junction_occupants.get(jid, {})
	var j: Dictionary = (lanes.get("junctions") as Array)[jid]
	var center: Vector2 = j["center"]
	for other in occ.keys():
		if not is_instance_valid(other) or not active_cars.has(other) or (other as Node2D).global_position.distance_to(center) > 260.0:
			occ.erase(other)
	if bool(j["roundabout"]):
		var entry_pos: Vector2 = lanes.call("node_position", entry_id)
		for other in occ.keys():
			if (other as Node2D).global_position.distance_to(entry_pos) < 95.0 and occ[other] != entry_id:
				_junction_occupants[jid] = occ
				return false
		if occ.size() >= 5:
			_junction_occupants[jid] = occ
			return false
	else:
		for other in occ.keys():
			if occ[other] != entry_id:
				_junction_occupants[jid] = occ
				return false
	occ[car] = entry_id
	_junction_occupants[jid] = occ
	return true


func junction_leave(jid: int, car: Node2D) -> void:
	if _junction_occupants.has(jid):
		(_junction_occupants[jid] as Dictionary).erase(car)


# --- Audio -----------------------------------------------------------------------

func _update_audio() -> void:
	if _ambience != null:
		var density := float(active_cars.size()) / float(maxi(max_cars, 1))
		var target := lerpf(AMB_DB_MIN, AMB_DB_MAX, clampf(density, 0.0, 1.0))
		_ambience.volume_db = lerpf(_ambience.volume_db, target, 0.3)
	var view := actual_view_rect().grow(160.0)
	var center := view.get_center()
	var candidates: Array[Node2D] = []
	for c in active_cars:
		if view.has_point(c.global_position):
			candidates.append(c)
	candidates.sort_custom(func(a: Node2D, b: Node2D) -> bool: return a.global_position.distance_squared_to(center) < b.global_position.distance_squared_to(center))
	for i in candidates.size():
		candidates[i].call("set_ai_engine", i < MAX_ENGINES)
	for c in active_cars:
		if not candidates.has(c):
			c.call("set_ai_engine", false)


func engines_playing() -> int:
	var n := 0
	for c in active_cars:
		if bool(c.call("is_engine_playing")):
			n += 1
	return n


# --- Stats (debug overlay / tests) ------------------------------------------------

func get_stats() -> Dictionary:
	var agents := 0
	for p in active_peds:
		if bool(p.call("uses_navigation")):
			agents += 1
	return {
		"pedestrians": active_peds.size(), "cars": active_cars.size(), "nav_agents": agents,
		"path_queue": _path_queue.size(), "path_requests": path_requests_last_frame,
		"engines": engines_playing(),
	}


func _exit_tree() -> void:
	if _ambience != null:
		_ambience.stop()
		_ambience.stream = null
