extends Node2D
## District 1 — Docas Velhas (GDD_MVP §6): 64×48 tiles of 32×32 px = 2048×1536 px.
## The map is generated in code from a tile grid (_grid) to keep the .tscn scene small and valid.
## Roads: avenues 4 tiles, streets 3 tiles, alleys 2 tiles, sidewalks 1 tile around the blocks.
## ART: the ground and rooftops are drawn with the tileset res://assets/art/tiles/docas_velhas_tileset.tres
##      (8×4 atlas of 32 px, coordinates in docs/art/ART_DIRECTION.md §5), cell by cell from _grid.
##      If the file is missing, the earlier procedural drawing is used. Collisions and layout do not change.
## Player-facing map labels go through tr() (keys MAP_* in res://translations/strings.csv).

const TILE := 32
const MAP_W := 64
const MAP_H := 48
const PIER_ROW := 40
const WATER_ROW := 44

enum T { LOT, BUILDING, SIDEWALK, ROAD, AVENUE, ALLEY, YARD, PLAZA, PIER, WATER }

const WAREHOUSE_LOT := Rect2i(8, 9, 16, 11)
const POLICE_STATION_LOT := Rect2i(43, 9, 13, 11)
const SUPPLIER_LOT := Rect2i(28, 23, 28, 13)
const RESTRICTED_RECT := Rect2i(44, 16, 11, 3)
const ROUNDABOUT_CENTER := Vector2(832, 688)
const ROUNDABOUT_RADIUS := 44.0

# [rectangle in tiles, kind, name, draw markings]
const ROADS: Array = [
	[Rect2i(2, 6, 58, 3), T.ROAD, "North Street", true],
	[Rect2i(2, 20, 58, 3), T.ROAD, "Central Street", true],
	[Rect2i(2, 36, 58, 4), T.AVENUE, "Quay Avenue", true],
	[Rect2i(2, 6, 3, 34), T.ROAD, "West Street", true],
	[Rect2i(24, 6, 4, 34), T.AVENUE, "Central Avenue", true],
	[Rect2i(40, 6, 3, 17), T.ROAD, "Garage Street", true],
	[Rect2i(56, 6, 4, 34), T.AVENUE, "Station Avenue", true],
	[Rect2i(22, 18, 8, 7), T.ROAD, "Roundabout", false],
	[Rect2i(6, 9, 2, 11), T.ALLEY, "Warehouse Alley", false],
	[Rect2i(28, 13, 12, 2), T.ALLEY, "Square Alley", false],
	[Rect2i(14, 23, 2, 13), T.ALLEY, "Container Alley", false],
]

# [rectangle in tiles, kind, name] — open areas (yards, square) without collision.
const YARDS: Array = [
	[Rect2i(9, 16, 13, 3), T.YARD, "Warehouse 4B Yard"],
	[Rect2i(20, 1, 12, 4), T.PLAZA, "Square"],
	[Rect2i(44, 16, 11, 3), T.YARD, "Police Station Yard"],
	[Rect2i(6, 24, 7, 11), T.YARD, "West Containers"],
	[Rect2i(17, 24, 6, 11), T.YARD, "East Containers"],
	[Rect2i(30, 31, 8, 4), T.YARD, "Supplier Quay"],
]

const CONTAINERS: Array = [
	Rect2(208, 792, 72, 56), Rect2(328, 880, 72, 56), Rect2(208, 980, 72, 56), Rect2(328, 1056, 72, 40),
	Rect2(560, 800, 72, 56), Rect2(648, 930, 72, 56), Rect2(560, 1040, 72, 56),
]
const CONTAINER_COLORS: Array = [Color(0.62, 0.22, 0.18), Color(0.18, 0.42, 0.6), Color(0.25, 0.5, 0.3), Color(0.75, 0.55, 0.15)]
const CRANES: Array = [Rect2(1672, 1288, 104, 104), Rect2(1840, 1288, 104, 104)]
const ROOF_PALETTE: Array = [Color(0.36, 0.34, 0.33), Color(0.31, 0.33, 0.36), Color(0.4, 0.36, 0.3), Color(0.3, 0.3, 0.28), Color(0.38, 0.31, 0.3)]

# [translation key, position, font size, colour]
const LABELS: Array = [
	["MAP_WAREHOUSE", Vector2(464, 400), 16, Color(1, 0.85, 0.55)],
	["MAP_POLICE_STATION", Vector2(1584, 410), 16, Color(0.65, 0.78, 1)],
	["MAP_RESTRICTED_ZONE", Vector2(1584, 560), 13, Color(1, 0.5, 0.5)],
	["MAP_SUPPLIER", Vector2(1340, 900), 15, Color(0.92, 0.9, 0.8)],
	["MAP_SQUARE", Vector2(832, 96), 15, Color(0.95, 0.95, 0.9)],
	["MAP_HOUSING", Vector2(330, 80), 14, Color(0.9, 0.9, 0.9)],
	["MAP_GARAGE", Vector2(1180, 80), 14, Color(0.9, 0.9, 0.9)],
	["MAP_TAVERN", Vector2(1620, 80), 14, Color(1, 0.8, 0.5)],
	["MAP_CONTAINERS", Vector2(304, 1104), 13, Color(0.9, 0.9, 0.9)],
	["MAP_CRANES", Vector2(1808, 1264), 14, Color(1, 0.85, 0.4)],
	["MAP_ESTUARY", Vector2(1024, 1480), 18, Color(0.6, 0.8, 1)],
	["MAP_STREET_NORTH", Vector2(1150, 240), 12, Color(1, 1, 1, 0.55)],
	["MAP_STREET_CENTRAL", Vector2(1150, 688), 12, Color(1, 1, 1, 0.55)],
	["MAP_AVENUE_QUAY", Vector2(1500, 1216), 12, Color(1, 1, 1, 0.55)],
]

var _grid := PackedInt32Array()
var _road_cover := PackedByteArray()
var _building_rects: Array[Rect2i] = []
var _tileset: Texture2D = null
const ArtLibrary := preload("res://scripts/art/art_library.gd")
# Atlas coordinates (column, row) of the Art tileset.
const AT_ASPHALT := Vector2i(0, 0)
const AT_ROAD_V := Vector2i(1, 0)
const AT_ROAD_H := Vector2i(2, 0)
const AT_OIL := Vector2i(5, 0)
const AT_SIDEWALK := Vector2i(0, 1)
const AT_CURB_N := Vector2i(1, 1)
const AT_CURB_S := Vector2i(2, 1)
const AT_CURB_W := Vector2i(3, 1)
const AT_CURB_E := Vector2i(4, 1)
const AT_CONCRETE := Vector2i(5, 1)
const AT_PIER := Vector2i(6, 1)
const AT_WATER := Vector2i(7, 1)
const AT_ROOF_CONCRETE := Vector2i(0, 2)
const AT_ROOF_METAL := Vector2i(1, 2)
const AT_ROOF_AC := Vector2i(2, 2)
const AT_CONTAINER_RUST := Vector2i(6, 2)
const AT_CONTAINER_TEAL := Vector2i(7, 2)
const AT_WORKBENCH := Vector2i(4, 3)


func _ready() -> void:
	_tileset = ArtLibrary.load_texture(ArtLibrary.TILESET)
	_build_grid()
	_building_rects = _merge_tiles(T.BUILDING, 10, 8)
	_build_collisions()
	_build_restricted_zone()
	_build_labels()
	queue_redraw()


# --- Grelha ---------------------------------------------------------------

func get_tile(x: int, y: int) -> int:
	if x < 0 or y < 0 or x >= MAP_W or y >= MAP_H:
		return -1
	return _grid[y * MAP_W + x]


func _set_tile(x: int, y: int, kind: int) -> void:
	if x < 0 or y < 0 or x >= MAP_W or y >= MAP_H:
		return
	_grid[y * MAP_W + x] = kind


func _fill_rect(r: Rect2i, kind: int) -> void:
	for y in range(r.position.y, r.end.y):
		for x in range(r.position.x, r.end.x):
			_set_tile(x, y, kind)


func _is_road_kind(kind: int) -> bool:
	return kind == T.ROAD or kind == T.AVENUE or kind == T.ALLEY


func _touches_road(x: int, y: int) -> bool:
	for dy in range(-1, 2):
		for dx in range(-1, 2):
			if _is_road_kind(get_tile(x + dx, y + dy)):
				return true
	return false


func _build_grid() -> void:
	_grid.resize(MAP_W * MAP_H)
	_grid.fill(T.LOT)
	_road_cover.resize(MAP_W * MAP_H)
	_road_cover.fill(0)
	for y in range(PIER_ROW, MAP_H):
		for x in MAP_W:
			_set_tile(x, y, T.PIER if y < WATER_ROW else T.WATER)
	for yard: Array in YARDS:
		_fill_rect(yard[0], yard[1])
	for road: Array in ROADS:
		var r: Rect2i = road[0]
		_fill_rect(r, road[1])
		for y in range(r.position.y, r.end.y):
			for x in range(r.position.x, r.end.x):
				_road_cover[y * MAP_W + x] += 1
	var sidewalks: Array[int] = []
	for y in MAP_H:
		for x in MAP_W:
			if get_tile(x, y) == T.LOT and _touches_road(x, y):
				sidewalks.append(y * MAP_W + x)
	for i in sidewalks:
		_grid[i] = T.SIDEWALK
	for i in _grid.size():
		if _grid[i] == T.LOT:
			_grid[i] = T.BUILDING


## Merges equal tiles into rectangles (size-limited to give the rooftops variety).
func _merge_tiles(kind: int, max_w: int, max_h: int) -> Array[Rect2i]:
	var used := PackedByteArray()
	used.resize(MAP_W * MAP_H)
	used.fill(0)
	var rects: Array[Rect2i] = []
	for y in MAP_H:
		for x in MAP_W:
			if used[y * MAP_W + x] == 1 or get_tile(x, y) != kind:
				continue
			var w := 0
			while x + w < MAP_W and w < max_w and get_tile(x + w, y) == kind and used[y * MAP_W + x + w] == 0:
				w += 1
			var h := 1
			var can_grow := true
			while can_grow and y + h < MAP_H and h < max_h:
				for i in w:
					if get_tile(x + i, y + h) != kind or used[(y + h) * MAP_W + x + i] == 1:
						can_grow = false
						break
				if can_grow:
					h += 1
			for yy in range(y, y + h):
				for xx in range(x, x + w):
					used[yy * MAP_W + xx] = 1
			rects.append(Rect2i(x, y, w, h))
	return rects


func _tile_rect_px(r: Rect2i) -> Rect2:
	return Rect2(Vector2(r.position * TILE), Vector2(r.size * TILE))


# --- Physics --------------------------------------------------------------

func _build_collisions() -> void:
	var body := StaticBody2D.new()
	body.name = "Collisions"
	body.collision_layer = 1 # World
	body.collision_mask = 0
	add_child(body)
	for r in _building_rects:
		_add_rect_shape(body, _tile_rect_px(r))
	# Estuary water (southern limit).
	_add_rect_shape(body, Rect2(0, WATER_ROW * TILE, MAP_W * TILE, (MAP_H - WATER_ROW) * TILE))
	for c: Rect2 in CONTAINERS:
		_add_rect_shape(body, c)
	for crane: Rect2 in CRANES:
		for corner: Vector2 in [Vector2.ZERO, Vector2(crane.size.x - 16, 0), Vector2(0, crane.size.y - 16), crane.size - Vector2(16, 16)]:
			_add_rect_shape(body, Rect2(crane.position + corner, Vector2(16, 16)))
	var circle := CircleShape2D.new()
	circle.radius = ROUNDABOUT_RADIUS
	var cs := CollisionShape2D.new()
	cs.shape = circle
	cs.position = ROUNDABOUT_CENTER
	body.add_child(cs)
	# World bounds.
	var w := float(MAP_W * TILE)
	var h := float(MAP_H * TILE)
	var t := 256.0
	_add_rect_shape(body, Rect2(-t, -t, w + 2.0 * t, t))
	_add_rect_shape(body, Rect2(-t, h, w + 2.0 * t, t))
	_add_rect_shape(body, Rect2(-t, 0, t, h))
	_add_rect_shape(body, Rect2(w, 0, t, h))


func _add_rect_shape(owner_body: CollisionObject2D, rect: Rect2) -> void:
	var shape := RectangleShape2D.new()
	shape.size = rect.size
	var cs := CollisionShape2D.new()
	cs.shape = shape
	cs.position = rect.get_center()
	owner_body.add_child(cs)


func _build_restricted_zone() -> void:
	var area := Area2D.new()
	area.name = "ZonaRestritaEsquadra"
	area.collision_layer = 0
	area.collision_mask = 2 | 4 # Player + Vehicles
	area.monitorable = false
	add_child(area)
	_add_rect_shape(area, _tile_rect_px(RESTRICTED_RECT))
	area.body_entered.connect(_on_restricted_body_entered)


func _on_restricted_body_entered(body: Node2D) -> void:
	var is_player := body.is_in_group("player")
	var is_driven := body.is_in_group("vehicles") and bool(body.get("occupied"))
	if is_player or is_driven:
		GameState.force_min_wanted_level(2, tr("NOTIF_RESTRICTED_ZONE"))


func _build_labels() -> void:
	var holder := Node2D.new()
	holder.name = "Labels"
	holder.z_index = 20
	add_child(holder)
	for entry: Array in LABELS:
		var label := Label.new()
		label.text = tr(str(entry[0]))
		label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		label.add_theme_font_size_override("font_size", int(entry[2]))
		label.add_theme_color_override("font_color", entry[3])
		label.add_theme_color_override("font_outline_color", Color(0, 0, 0, 0.85))
		label.add_theme_constant_override("outline_size", 5)
		label.mouse_filter = Control.MOUSE_FILTER_IGNORE
		label.size = Vector2(320, 48)
		var pos: Vector2 = entry[1]
		label.position = pos - label.size * 0.5
		holder.add_child(label)


# --- Procedural drawing ---------------------------------------------------

func _tile_color(kind: int, x: int, y: int) -> Color:
	var checker := float((x + y) % 2) * 0.03
	match kind:
		T.ROAD:
			return Color(0.17, 0.18, 0.2)
		T.AVENUE:
			return Color(0.14, 0.15, 0.17)
		T.ALLEY:
			return Color(0.23, 0.21, 0.2)
		T.SIDEWALK:
			return Color(0.46, 0.46, 0.47).darkened(checker)
		T.YARD:
			return Color(0.28, 0.28, 0.29).darkened(checker * 0.5)
		T.PLAZA:
			return Color(0.52, 0.48, 0.42).darkened(checker)
		T.PIER:
			return Color(0.37, 0.33, 0.29)
		T.WATER:
			return Color(0.06, 0.17, 0.27)
	return Color(0.3, 0.3, 0.3)


func _draw_atlas_tile(atlas: Vector2i, x: int, y: int) -> void:
	var src := Rect2(Vector2(atlas * TILE), Vector2(TILE, TILE))
	draw_texture_rect_region(_tileset, Rect2(x * TILE, y * TILE, TILE, TILE), src)


## Atlas tile for a ground cell (outside the buildings).
func _ground_atlas(x: int, y: int) -> Vector2i:
	var kind := get_tile(x, y)
	match kind:
		T.ROAD, T.AVENUE:
			return AT_OIL if (x * 7 + y * 3) % 23 == 0 else AT_ASPHALT
		T.ALLEY:
			return AT_ASPHALT
		T.SIDEWALK:
			# Curb on the side facing the road (only when exactly one side is adjacent).
			var n := _is_road_kind(get_tile(x, y - 1))
			var s := _is_road_kind(get_tile(x, y + 1))
			var w := _is_road_kind(get_tile(x - 1, y))
			var e := _is_road_kind(get_tile(x + 1, y))
			var count := int(n) + int(s) + int(w) + int(e)
			if count == 1:
				if n:
					return AT_CURB_N
				if s:
					return AT_CURB_S
				if w:
					return AT_CURB_W
				return AT_CURB_E
			return AT_SIDEWALK
		T.YARD:
			return AT_CONCRETE
		T.PLAZA:
			return AT_SIDEWALK
		T.PIER:
			return AT_PIER
		T.WATER:
			return AT_WATER
	return AT_CONCRETE


func _roof_atlas(x: int, y: int) -> Vector2i:
	var h := absi(x * 31 + y * 17)
	if h % 9 == 0:
		return AT_ROOF_AC
	if h % 3 == 0:
		return AT_ROOF_METAL
	return AT_ROOF_CONCRETE


func _draw() -> void:
	if _tileset != null:
		for y in MAP_H:
			for x in MAP_W:
				if get_tile(x, y) == T.BUILDING:
					_draw_atlas_tile(_roof_atlas(x, y), x, y)
				else:
					_draw_atlas_tile(_ground_atlas(x, y), x, y)
		_draw_markings()
		_draw_pier_edge()
		_draw_restricted()
		_draw_rotunda()
		_draw_containers_tiled()
		_draw_building_edges()
		_draw_cranes()
		return
	for y in MAP_H:
		for x in MAP_W:
			draw_rect(Rect2(x * TILE, y * TILE, TILE, TILE), _tile_color(get_tile(x, y), x, y))
	_draw_curbs()
	_draw_markings()
	_draw_water_and_pier()
	_draw_restricted()
	_draw_rotunda()
	_draw_containers()
	_draw_buildings()
	_draw_cranes()


func _draw_curbs() -> void:
	var curb := Color(0.64, 0.64, 0.62)
	for y in MAP_H:
		for x in MAP_W:
			if get_tile(x, y) != T.SIDEWALK:
				continue
			var o := Vector2(x * TILE, y * TILE)
			if _is_road_kind(get_tile(x, y - 1)):
				draw_line(o, o + Vector2(TILE, 0), curb, 3.0)
			if _is_road_kind(get_tile(x, y + 1)):
				draw_line(o + Vector2(0, TILE), o + Vector2(TILE, TILE), curb, 3.0)
			if _is_road_kind(get_tile(x - 1, y)):
				draw_line(o, o + Vector2(0, TILE), curb, 3.0)
			if _is_road_kind(get_tile(x + 1, y)):
				draw_line(o + Vector2(TILE, 0), o + Vector2(TILE, TILE), curb, 3.0)


func _is_crossing(p: Vector2) -> bool:
	var tx := floori(p.x / TILE)
	var ty := floori(p.y / TILE)
	if tx < 0 or ty < 0 or tx >= MAP_W or ty >= MAP_H:
		return true
	return _road_cover[ty * MAP_W + tx] > 1


func _road_point(px: Rect2, horizontal: bool, along: float, offset: float) -> Vector2:
	if horizontal:
		return Vector2(px.position.x + along, px.position.y + px.size.y * 0.5 + offset)
	return Vector2(px.position.x + px.size.x * 0.5 + offset, px.position.y + along)


func _draw_markings() -> void:
	var white := Color(0.92, 0.92, 0.88, 0.8)
	var yellow := Color(0.95, 0.75, 0.15, 0.9)
	for road: Array in ROADS:
		if not bool(road[3]):
			continue
		var r: Rect2i = road[0]
		var kind: int = road[1]
		var px := _tile_rect_px(r)
		var horizontal := r.size.x >= r.size.y
		var length := px.size.x if horizontal else px.size.y
		var across := px.size.y if horizontal else px.size.x
		var steps := int(length / TILE)
		for i in steps:
			var s := float(i * TILE)
			if _is_crossing(_road_point(px, horizontal, s + 16.0, 0.0)):
				continue
			if kind == T.AVENUE:
				for off: float in [-3.0, 3.0]:
					draw_line(_road_point(px, horizontal, s, off), _road_point(px, horizontal, s + TILE, off), yellow, 2.0)
				for off: float in [-across * 0.25, across * 0.25]:
					draw_line(_road_point(px, horizontal, s + 8.0, off), _road_point(px, horizontal, s + 24.0, off), white, 2.0)
			else:
				draw_line(_road_point(px, horizontal, s + 8.0, 0.0), _road_point(px, horizontal, s + 24.0, 0.0), white, 2.0)


func _draw_water_and_pier() -> void:
	var w := float(MAP_W * TILE)
	var water_y := float(WATER_ROW * TILE)
	# Pier planks.
	for i in range(PIER_ROW * TILE + 16, WATER_ROW * TILE, 16):
		draw_line(Vector2(0, i), Vector2(w, i), Color(0.3, 0.27, 0.24), 1.0)
	# Yellow/black safety edge.
	draw_rect(Rect2(0, water_y - 6, w, 6), Color(0.9, 0.75, 0.1))
	for x in range(0, int(w), 24):
		draw_rect(Rect2(x, water_y - 6, 10, 6), Color(0.1, 0.1, 0.1))
	for x in range(48, int(w), 128):
		draw_circle(Vector2(x, water_y - 16), 5.0, Color(0.2, 0.2, 0.22))
	# Waves.
	var water_h := float((MAP_H - WATER_ROW) * TILE)
	for i in 70:
		var px := fposmod(i * 197.0, w)
		var py := water_y + 12.0 + fposmod(i * 53.0, water_h - 24.0)
		draw_line(Vector2(px, py), Vector2(px + 18.0, py), Color(0.3, 0.5, 0.65, 0.5), 2.0)


func _draw_pier_edge() -> void:
	var w := float(MAP_W * TILE)
	var water_y := float(WATER_ROW * TILE)
	draw_rect(Rect2(0, water_y - 6, w, 6), Color(0.9, 0.75, 0.1))
	for x in range(0, int(w), 24):
		draw_rect(Rect2(x, water_y - 6, 10, 6), Color(0.1, 0.1, 0.1))
	for x in range(48, int(w), 128):
		draw_circle(Vector2(x, water_y - 16), 5.0, Color(0.2, 0.2, 0.22))


## Containers drawn with the atlas container tiles (same collisions as before).
func _draw_containers_tiled() -> void:
	var idx := 0
	for c: Rect2 in CONTAINERS:
		var atlas := AT_CONTAINER_RUST if idx % 2 == 0 else AT_CONTAINER_TEAL
		idx += 1
		draw_rect(Rect2(c.position + Vector2(4, 4), c.size), Color(0, 0, 0, 0.3))
		var src := Rect2(Vector2(atlas * TILE), Vector2(TILE, TILE))
		var cols := int(c.size.x / TILE)
		var rows := int(c.size.y / TILE)
		for j in rows:
			for i in cols:
				draw_texture_rect_region(_tileset, Rect2(c.position + Vector2(i * TILE, j * TILE), Vector2(TILE, TILE)), src)


## Dark outline and a shadow to the south of the buildings, for 2.5D readability (ART_DIRECTION §1).
func _draw_building_edges() -> void:
	for r in _building_rects:
		var px := _tile_rect_px(r)
		draw_rect(Rect2(px.position + Vector2(0, px.size.y), Vector2(px.size.x + 5, 5)), Color(0, 0, 0, 0.3))
		draw_rect(Rect2(px.end, Vector2(5, 5)), Color(0, 0, 0, 0.3))
		draw_rect(px, Color(0.06, 0.07, 0.09, 0.9), false, 2.0)


func _draw_restricted() -> void:
	var px := _tile_rect_px(RESTRICTED_RECT)
	draw_rect(px, Color(0.85, 0.1, 0.1, 0.18))
	draw_rect(px, Color(0.9, 0.2, 0.2, 0.8), false, 3.0)


func _draw_rotunda() -> void:
	draw_circle(ROUNDABOUT_CENTER, ROUNDABOUT_RADIUS + 8.0, Color(0.85, 0.85, 0.8))
	draw_circle(ROUNDABOUT_CENTER, ROUNDABOUT_RADIUS, Color(0.2, 0.36, 0.2))
	draw_circle(ROUNDABOUT_CENTER + Vector2(-12, -8), 12.0, Color(0.15, 0.3, 0.15))
	draw_circle(ROUNDABOUT_CENTER + Vector2(14, 10), 10.0, Color(0.15, 0.3, 0.15))


func _draw_containers() -> void:
	var idx := 0
	for c: Rect2 in CONTAINERS:
		var col: Color = CONTAINER_COLORS[idx % CONTAINER_COLORS.size()]
		idx += 1
		draw_rect(Rect2(c.position + Vector2(4, 4), c.size), Color(0, 0, 0, 0.3))
		draw_rect(c, col)
		for x in range(int(c.position.x) + 6, int(c.end.x) - 2, 6):
			draw_line(Vector2(x, c.position.y + 2), Vector2(x, c.end.y - 2), col.darkened(0.25), 1.0)
		if c.size.y > 40.0:
			draw_line(Vector2(c.position.x, c.get_center().y), Vector2(c.end.x, c.get_center().y), Color(0, 0, 0, 0.5), 2.0)


func _roof_color(r: Rect2i) -> Color:
	if POLICE_STATION_LOT.intersects(r):
		return Color(0.26, 0.33, 0.52)
	if WAREHOUSE_LOT.intersects(r):
		return Color(0.47, 0.31, 0.22)
	if SUPPLIER_LOT.intersects(r):
		return Color(0.42, 0.38, 0.3)
	return ROOF_PALETTE[absi(r.position.x * 7 + r.position.y * 13) % ROOF_PALETTE.size()]


func _draw_buildings() -> void:
	for r in _building_rects:
		var px := _tile_rect_px(r)
		draw_rect(Rect2(px.position + Vector2(6, 6), px.size), Color(0, 0, 0, 0.28))
	for r in _building_rects:
		var px := _tile_rect_px(r)
		var base := _roof_color(r)
		draw_rect(px, base.darkened(0.3))
		var roof := px.grow(-4.0)
		draw_rect(roof, base)
		draw_rect(Rect2(roof.position, Vector2(roof.size.x, 3)), base.lightened(0.15))
		if r.size.x >= 3 and r.size.y >= 3:
			draw_rect(Rect2(roof.position + roof.size * 0.3, Vector2(10, 10)), base.darkened(0.35))
			draw_rect(Rect2(roof.position + roof.size * 0.65, Vector2(14, 8)), base.darkened(0.25))


func _draw_cranes() -> void:
	var yellow := Color(0.9, 0.68, 0.12)
	for crane: Rect2 in CRANES:
		for corner: Vector2 in [Vector2.ZERO, Vector2(crane.size.x - 16, 0), Vector2(0, crane.size.y - 16), crane.size - Vector2(16, 16)]:
			draw_rect(Rect2(crane.position + corner, Vector2(16, 16)), Color(0.25, 0.25, 0.27))
		draw_rect(crane.grow(-6.0), yellow, false, 4.0)
		var top := Vector2(crane.get_center().x, crane.position.y + 8.0)
		draw_line(top, Vector2(top.x, float(MAP_H * TILE) - 40.0), Color(yellow, 0.85), 8.0)
		draw_line(crane.position + Vector2(8, 8), crane.end - Vector2(8, 8), Color(yellow, 0.7), 3.0)
