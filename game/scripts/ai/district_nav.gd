extends RefCounted
## Pedestrian navigation data for Docas Velhas, built from the district tile grid:
## a NavigationPolygon (navigation layer 1) made of one quad per walkable tile (sidewalks, square, pier,
## alleys and crosswalk strips at every junction arm). Quads share grid vertices, so the mesh is connected.
## Also gives the list of sidewalk points used for wandering and spawning.

const District := preload("res://scripts/world/docas_velhas.gd")
const TILE := 32

var sidewalk_points: PackedVector2Array = []
var walkable := PackedByteArray()
var polygon_count: int = 0


func build_polygon(district: Node, lanes: RefCounted) -> NavigationPolygon:
	var w := District.MAP_W
	var h := District.MAP_H
	walkable.resize(w * h)
	walkable.fill(0)
	for y in h:
		for x in w:
			var t: int = district.call("get_tile", x, y)
			if t == District.T.SIDEWALK or t == District.T.PLAZA:
				walkable[y * w + x] = 1
				sidewalk_points.append(Vector2((x + 0.5) * TILE, (y + 0.5) * TILE))
			elif t == District.T.ALLEY or t == District.T.PIER:
				walkable[y * w + x] = 1
	# Crosswalks: the first strip of road tiles outside every junction box, across the whole road.
	for j: Dictionary in lanes.get("junctions"):
		var c: Vector2 = j["center"]
		var half: Vector2 = j["half"]
		var hp: Rect2 = j["h"]["px"]
		var vp: Rect2 = j["v"]["px"]
		var east := floori((c.x + half.x + 1.0) / TILE)
		var west := floori((c.x - half.x - 1.0) / TILE)
		var north := floori((c.y - half.y - 1.0) / TILE)
		var south := floori((c.y + half.y + 1.0) / TILE)
		for ty in range(floori(hp.position.y / TILE), floori(hp.end.y / TILE)):
			_mark(east, ty)
			_mark(west, ty)
		for tx in range(floori(vp.position.x / TILE), floori(vp.end.x / TILE)):
			_mark(tx, north)
			_mark(tx, south)
	var nav := NavigationPolygon.new()
	var verts := PackedVector2Array()
	var polys: Array[PackedInt32Array] = []
	var index := {}
	for y in h:
		for x in w:
			if walkable[y * w + x] == 0:
				continue
			var ids := PackedInt32Array()
			for corner: Vector2i in [Vector2i(x, y), Vector2i(x + 1, y), Vector2i(x + 1, y + 1), Vector2i(x, y + 1)]:
				var key := corner.y * (w + 1) + corner.x
				if not index.has(key):
					index[key] = verts.size()
					verts.append(Vector2(corner * TILE))
				ids.append(int(index[key]))
			polys.append(ids)
	nav.vertices = verts # vertices first, then the polygons that index them
	for ids in polys:
		nav.add_polygon(ids)
	polygon_count = polys.size()
	return nav


func _mark(x: int, y: int) -> void:
	if x < 0 or y < 0 or x >= District.MAP_W or y >= District.MAP_H:
		return
	walkable[y * District.MAP_W + x] = 1


func is_walkable(p: Vector2) -> bool:
	var x := floori(p.x / TILE)
	var y := floori(p.y / TILE)
	if x < 0 or y < 0 or x >= District.MAP_W or y >= District.MAP_H:
		return false
	return walkable[y * District.MAP_W + x] == 1
