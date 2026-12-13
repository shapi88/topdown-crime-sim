extends RefCounted
## Directed lane graph for car traffic, generated from the Docas Velhas road layout (docas_velhas.gd ROADS).
## Right-hand traffic (Portugal): eastbound cars use the south lane, westbound the north lane,
## southbound the west lane and northbound the east lane. Routes are found with AStar2D.
## Every junction gets an entry node and an exit node per arm; junction nodes are connected for straight,
## left and right movements (no U-turns). The Central Street / Central Avenue junction is a roundabout:
## a ring of 8 nodes circulating anticlockwise (as seen on screen), which is the Portuguese direction.

const District := preload("res://scripts/world/docas_velhas.gd")

enum Kind { ENTRY, EXIT, MID, RING }
enum Arm { E, W, N, S }

const ARM_MARGIN := 6.0
const RING_RADIUS := 78.0
const RING_NODES := 8
const SAMPLE_SPACING := 96.0
const ROUNDABOUT_HALF := Vector2(128, 112) # the roundabout tile rect is 8×7 tiles

var astar := AStar2D.new()
var kinds: PackedInt32Array = []
var node_junction: PackedInt32Array = []
var node_dir: PackedVector2Array = []
var junctions: Array[Dictionary] = [] # {center, half, roundabout, entries: {arm: id}, exits: {arm: id}, ring: [ids]}
var samples: Array[Dictionary] = [] # spawn points on lanes: {pos, dir, next: node id}
var lane_segments: Array[PackedVector2Array] = [] # [from, to] lane centre lines (tests / debug)
var road_px: Array[Rect2] = [] # every drivable rectangle (roads, avenues, roundabout)


func build() -> void:
	var hroads: Array[Dictionary] = []
	var vroads: Array[Dictionary] = []
	for road: Array in District.ROADS:
		var kind: int = road[1]
		var r: Rect2i = road[0]
		var px := Rect2(Vector2(r.position * District.TILE), Vector2(r.size * District.TILE))
		if kind == District.T.ROAD or kind == District.T.AVENUE:
			road_px.append(px)
		if not bool(road[3]) or (kind != District.T.ROAD and kind != District.T.AVENUE):
			continue # roundabout box and alleys are not lane roads
		var horizontal := r.size.x >= r.size.y
		var across := px.size.y if horizontal else px.size.x
		var d := {
			"px": px, "horizontal": horizontal, "half": across * 0.5, "off": across * 0.25,
			"center": px.get_center().y if horizontal else px.get_center().x,
			"from": px.position.x if horizontal else px.position.y,
			"to": px.end.x if horizontal else px.end.y,
			"junctions": [],
		}
		if horizontal:
			hroads.append(d)
		else:
			vroads.append(d)
	# Junctions = crossings of a horizontal and a vertical lane road.
	for h in hroads:
		for v in vroads:
			var hp: Rect2 = h["px"]
			var vp: Rect2 = v["px"]
			if not hp.intersects(vp):
				continue
			var c := Vector2(float(v["center"]), float(h["center"]))
			var roundabout := c.distance_to(District.ROUNDABOUT_CENTER) < 16.0
			var half := ROUNDABOUT_HALF if roundabout else Vector2(float(v["half"]), float(h["half"]))
			var j := {"center": c, "half": half, "roundabout": roundabout, "entries": {}, "exits": {}, "ring": [], "h": h, "v": v}
			junctions.append(j)
			(h["junctions"] as Array).append(junctions.size() - 1)
			(v["junctions"] as Array).append(junctions.size() - 1)
	for ji in junctions.size():
		_build_junction(ji)
	# Lane segments between consecutive junctions of each road.
	for h in hroads:
		var js: Array = h["junctions"]
		js.sort_custom(func(a: int, b: int) -> bool: return junctions[a]["center"].x < junctions[b]["center"].x)
		for i in js.size() - 1:
			_link(js[i], Arm.E, js[i + 1], Arm.W)
			_link(js[i + 1], Arm.W, js[i], Arm.E)
	for v in vroads:
		var js: Array = v["junctions"]
		js.sort_custom(func(a: int, b: int) -> bool: return junctions[a]["center"].y < junctions[b]["center"].y)
		for i in js.size() - 1:
			_link(js[i], Arm.S, js[i + 1], Arm.N)
			_link(js[i + 1], Arm.N, js[i], Arm.S)
	road_px.append(Rect2(District.ROUNDABOUT_CENTER - ROUNDABOUT_HALF, ROUNDABOUT_HALF * 2.0))


func _add(pos: Vector2, kind: int, junction: int, dir: Vector2) -> int:
	var id := astar.get_available_point_id()
	astar.add_point(id, pos)
	kinds.append(kind)
	node_junction.append(junction)
	node_dir.append(dir)
	return id


static func arm_vector(arm: int) -> Vector2:
	match arm:
		Arm.E: return Vector2.RIGHT
		Arm.W: return Vector2.LEFT
		Arm.N: return Vector2.UP
	return Vector2.DOWN


func _arm_exists(j: Dictionary, arm: int) -> bool:
	var h: Dictionary = j["h"]
	var v: Dictionary = j["v"]
	var c: Vector2 = j["center"]
	var half: Vector2 = j["half"]
	match arm:
		Arm.E: return float(h["to"]) > c.x + half.x + 8.0
		Arm.W: return float(h["from"]) < c.x - half.x - 8.0
		Arm.N: return float(v["from"]) < c.y - half.y - 8.0
	return float(v["to"]) > c.y + half.y + 8.0


func _build_junction(ji: int) -> void:
	var j: Dictionary = junctions[ji]
	var c: Vector2 = j["center"]
	var half: Vector2 = j["half"]
	var oh := float(j["h"]["off"])
	var ov := float(j["v"]["off"])
	var m := ARM_MARGIN
	var entries: Dictionary = j["entries"]
	var exits: Dictionary = j["exits"]
	for arm in [Arm.E, Arm.W, Arm.N, Arm.S]:
		if not _arm_exists(j, arm):
			continue
		match arm:
			Arm.E:
				entries[arm] = _add(Vector2(c.x + half.x + m, c.y - oh), Kind.ENTRY, ji, Vector2.LEFT)
				exits[arm] = _add(Vector2(c.x + half.x + m, c.y + oh), Kind.EXIT, ji, Vector2.RIGHT)
			Arm.W:
				entries[arm] = _add(Vector2(c.x - half.x - m, c.y + oh), Kind.ENTRY, ji, Vector2.RIGHT)
				exits[arm] = _add(Vector2(c.x - half.x - m, c.y - oh), Kind.EXIT, ji, Vector2.LEFT)
			Arm.N:
				entries[arm] = _add(Vector2(c.x - ov, c.y - half.y - m), Kind.ENTRY, ji, Vector2.DOWN)
				exits[arm] = _add(Vector2(c.x + ov, c.y - half.y - m), Kind.EXIT, ji, Vector2.UP)
			Arm.S:
				entries[arm] = _add(Vector2(c.x + ov, c.y + half.y + m), Kind.ENTRY, ji, Vector2.UP)
				exits[arm] = _add(Vector2(c.x - ov, c.y + half.y + m), Kind.EXIT, ji, Vector2.DOWN)
	if bool(j["roundabout"]):
		_build_ring(ji)
		return
	for a in entries.keys():
		for b in exits.keys():
			if a == b:
				continue # no U-turns
			var e_id: int = entries[a]
			var x_id: int = exits[b]
			var in_dir := node_dir[e_id]
			var out_dir := node_dir[x_id]
			if in_dir.is_equal_approx(out_dir):
				astar.connect_points(e_id, x_id, false)
				continue
			# Turn: go through the point where the incoming and outgoing lane lines cross.
			var ep := astar.get_point_position(e_id)
			var xp := astar.get_point_position(x_id)
			var corner := Vector2(xp.x, ep.y) if absf(in_dir.x) > 0.5 else Vector2(ep.x, xp.y)
			var mid := _add(corner, Kind.MID, ji, out_dir)
			astar.connect_points(e_id, mid, false)
			astar.connect_points(mid, x_id, false)


func _build_ring(ji: int) -> void:
	var j: Dictionary = junctions[ji]
	var c: Vector2 = j["center"]
	var ring: Array = j["ring"]
	# Node k sits at angle -22.5° - k·45°; increasing k = anticlockwise on screen (y points down).
	for k in RING_NODES:
		var ang := deg_to_rad(-22.5 - 45.0 * k)
		var tangent := Vector2.from_angle(ang - PI / 2.0)
		ring.append(_add(c + Vector2.from_angle(ang) * RING_RADIUS, Kind.RING, ji, tangent))
	for k in RING_NODES:
		astar.connect_points(ring[k], ring[(k + 1) % RING_NODES], false)
	var arm_angle := {Arm.E: 0.0, Arm.S: 90.0, Arm.W: 180.0, Arm.N: 270.0}
	for arm in (j["entries"] as Dictionary).keys():
		astar.connect_points(j["entries"][arm], ring[_ring_index(float(arm_angle[arm]) - 22.5)], false)
	for arm in (j["exits"] as Dictionary).keys():
		astar.connect_points(ring[_ring_index(float(arm_angle[arm]) + 22.5)], j["exits"][arm], false)


func _ring_index(angle_deg: float) -> int:
	# angle = -22.5 - 45k  ->  k = (-22.5 - angle) / 45
	return posmod(roundi((-22.5 - angle_deg) / 45.0), RING_NODES)


func _link(j_from: int, arm_from: int, j_to: int, arm_to: int) -> void:
	var exits: Dictionary = junctions[j_from]["exits"]
	var entries: Dictionary = junctions[j_to]["entries"]
	if not exits.has(arm_from) or not entries.has(arm_to):
		return
	var a: int = exits[arm_from]
	var b: int = entries[arm_to]
	astar.connect_points(a, b, false)
	var pa := astar.get_point_position(a)
	var pb := astar.get_point_position(b)
	lane_segments.append(PackedVector2Array([pa, pb]))
	var length := pa.distance_to(pb)
	var dir := (pb - pa) / maxf(length, 0.001)
	var n := floori(length / SAMPLE_SPACING)
	for i in range(1, n):
		samples.append({"pos": pa + dir * SAMPLE_SPACING * i, "dir": dir, "next": b})


# --- Queries --------------------------------------------------------------

func node_position(id: int) -> Vector2:
	return astar.get_point_position(id)


func random_destination() -> int:
	var ids := astar.get_point_ids()
	for _i in 12:
		var id: int = ids[randi() % ids.size()]
		if kinds[id] == Kind.EXIT:
			return id
	return ids[0]


## Point path (ids) from a node to a random far destination. Empty if unreachable.
func random_route(from_id: int, min_nodes: int = 6) -> PackedInt64Array:
	for _i in 8:
		var dest := random_destination()
		if dest == from_id:
			continue
		var ids := astar.get_id_path(from_id, dest)
		if ids.size() >= min_nodes:
			return ids
	return PackedInt64Array()


## True if a world point is on a drivable surface (road, avenue or roundabout box).
func is_on_road(p: Vector2, margin: float = 0.0) -> bool:
	for r in road_px:
		if r.grow(margin).has_point(p):
			return true
	return false
