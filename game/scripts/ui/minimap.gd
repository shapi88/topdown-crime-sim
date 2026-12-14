extends Control
## HUD minimap (Art §10: 94×94 screen inside a 110×110 inset panel).
## - The district (roads, buildings, water) is baked once into an ImageTexture and drawn in _draw(),
##   clipped by clip_contents; no SubViewport.
## - Rotates with the player's heading (player arrow fixed, pointing up) unless rotation is turned off
##   (pause menu option, saved in user://settings.cfg); "N" marker on the rim.
## - Zooms out with the vehicle speed (1× on foot / slow, up to 2× at top speed).
## - Blips: player, cars (AI traffic in grey), police (group "police"), and points of interest from the
##   group "minimap_poi" (meta "minimap_icon": shop, client, objective, hospital, gun_shop, lab, politics).
## Blip data is refreshed at 20 Hz into a pooled array and the control redraws at 30 Hz; the cost is
## measured and exposed as last_cost_ms (shown on the F3 debug overlay when present).

const UiSkin := preload("res://scripts/art/ui_skin.gd")

const SETTINGS_FILE := "user://settings.cfg"
const PX_PER_TILE := 4 # baked map: 1 minimap pixel = 8 world pixels at 1× zoom
const WORLD_PER_PX := 32.0 / PX_PER_TILE
const BLIP_HZ := 20.0
const DRAW_HZ := 30.0
const MAX_BLIPS := 96
const RANGE_MARGIN := 8.0
const ICON_TYPES := {
	"player": UiSkin.MM_PLAYER, "car": UiSkin.MM_CAR, "police": UiSkin.MM_POLICE, "shop": UiSkin.MM_SHOP,
	"client": UiSkin.MM_CLIENT, "objective": UiSkin.MM_OBJECTIVE, "hospital": UiSkin.MM_HOSPITAL,
	"gun_shop": UiSkin.MM_GUN_SHOP, "lab": UiSkin.MM_LAB, "safehouse": UiSkin.MM_LAB, "politics": UiSkin.MM_POLITICS,
}
const TILE_COLORS := {
	0: Color8(0x2A, 0x2C, 0x2A), # LOT
	1: Color8(0x5A, 0x4A, 0x44), # BUILDING
	2: Color8(0x6E, 0x70, 0x74), # SIDEWALK
	3: Color8(0x24, 0x25, 0x2A), # ROAD
	4: Color8(0x1C, 0x1D, 0x22), # AVENUE
	5: Color8(0x3A, 0x3A, 0x3E), # ALLEY
	6: Color8(0x46, 0x46, 0x3C), # YARD
	7: Color8(0x7C, 0x76, 0x6A), # PLAZA
	8: Color8(0x6A, 0x52, 0x3A), # PIER
	9: Color8(0x1C, 0x3C, 0x5E), # WATER
}

static var rotate_with_player: bool = true

var zoom_level: float = 1.0 # 1 = 8 world px per minimap px
var last_cost_ms: float = 0.0
var avg_cost_ms: float = 0.0
var blip_count: int = 0
var _map_tex: ImageTexture = null
var _map_size := Vector2.ZERO
var _blip_pos := PackedVector2Array() # pooled: world positions
var _blip_kind := PackedInt32Array()
var _blip_rot := PackedFloat32Array()
var _blip_timer: float = 0.0
var _draw_timer: float = 0.0
var _center := Vector2.ZERO
var _heading: float = 0.0
var _time: float = 0.0
var _icons: Array[Texture2D] = []
var _font: Font = null


func _ready() -> void:
	clip_contents = true
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	_blip_pos.resize(MAX_BLIPS)
	_blip_kind.resize(MAX_BLIPS)
	_blip_rot.resize(MAX_BLIPS)
	for i in 10:
		_icons.append(UiSkin.icon(UiSkin.MINIMAP_ICONS, i))
	_font = UiSkin.text_font()
	load_settings()
	call_deferred("bake")


static func load_settings() -> void:
	var cfg := ConfigFile.new()
	if cfg.load(SETTINGS_FILE) == OK:
		rotate_with_player = cfg.get_value("ui", "minimap_rotate", true) == true


static func set_rotation_enabled(value: bool) -> void:
	rotate_with_player = value
	var cfg := ConfigFile.new()
	cfg.load(SETTINGS_FILE) # missing file is fine
	cfg.set_value("ui", "minimap_rotate", value)
	cfg.save(SETTINGS_FILE)


## Bakes the district tile grid into a small texture (1 tile = PX_PER_TILE pixels).
func bake() -> void:
	var map := _find_map()
	if map == null or not map.has_method("get_tile"):
		return
	var w := int(map.get("MAP_W")) if map.get("MAP_W") != null else 64
	var h := int(map.get("MAP_H")) if map.get("MAP_H") != null else 48
	var img := Image.create(w * PX_PER_TILE, h * PX_PER_TILE, false, Image.FORMAT_RGBA8)
	for ty in h:
		for tx in w:
			var kind := int(map.call("get_tile", tx, ty))
			var col: Color = TILE_COLORS.get(kind, Color.BLACK)
			img.fill_rect(Rect2i(tx * PX_PER_TILE, ty * PX_PER_TILE, PX_PER_TILE, PX_PER_TILE), col)
			if kind == 1: # 1 px darker roof edge for readability
				img.fill_rect(Rect2i(tx * PX_PER_TILE, ty * PX_PER_TILE + PX_PER_TILE - 1, PX_PER_TILE, 1), col.darkened(0.35))
	_map_tex = ImageTexture.create_from_image(img)
	_map_size = Vector2(img.get_size())
	queue_redraw()


func _find_map() -> Node:
	var scene := get_tree().current_scene
	if scene != null:
		var m := scene.get_node_or_null("DocasVelhas")
		if m != null:
			return m
	var found := get_tree().root.find_child("DocasVelhas", true, false)
	return found if found != null else get_tree().get_first_node_in_group("district_map")


func _process(delta: float) -> void:
	_time += delta
	_blip_timer -= delta
	_draw_timer -= delta
	var t0 := Time.get_ticks_usec()
	if _blip_timer <= 0.0:
		_blip_timer = 1.0 / BLIP_HZ
		_refresh_blips()
	if _draw_timer <= 0.0:
		_draw_timer = 1.0 / DRAW_HZ
		_update_view(1.0 / DRAW_HZ)
		queue_redraw()
	last_cost_ms = float(Time.get_ticks_usec() - t0) / 1000.0
	avg_cost_ms = lerpf(avg_cost_ms, last_cost_ms, 0.05)


func _update_view(dt: float) -> void:
	var player := get_tree().get_first_node_in_group("player") as Node2D
	var vehicle: Node2D = GameState.active_vehicle if is_instance_valid(GameState.active_vehicle) else null
	var target: Node2D = vehicle if vehicle != null else player
	if target == null:
		return
	_center = target.global_position
	if vehicle != null:
		_heading = vehicle.global_rotation
	elif player != null and player.get("facing_angle") != null:
		_heading = float(player.get("facing_angle"))
	var speed := 0.0
	if vehicle is CharacterBody2D:
		speed = (vehicle as CharacterBody2D).velocity.length()
	var z := lerpf(1.0, 2.0, clampf((speed - 120.0) / 380.0, 0.0, 1.0))
	zoom_level = lerpf(zoom_level, z, 1.0 - exp(-3.0 * dt))


func _refresh_blips() -> void:
	var n := 0
	var radius := (size.length() * 0.5 + RANGE_MARGIN) * WORLD_PER_PX * maxf(zoom_level, 1.0)
	var tree := get_tree()
	var active: Node = GameState.active_vehicle
	for group_name: String in ["police", "vehicles", "ai_traffic", "minimap_poi"]:
		for node in tree.get_nodes_in_group(group_name):
			if n >= MAX_BLIPS:
				break
			var n2 := node as Node2D
			if n2 == null or not n2.is_visible_in_tree() or n2 == active:
				continue
			var kind := -1
			match group_name:
				"police":
					kind = UiSkin.MM_POLICE
				"vehicles", "ai_traffic":
					if n2.is_in_group("police") or (group_name == "vehicles" and n2.is_in_group("ai_traffic")):
						continue # drawn once, by its most specific group
					kind = UiSkin.MM_CAR + (100 if group_name == "ai_traffic" else 0)
				"minimap_poi":
					kind = int(ICON_TYPES.get(str(n2.get_meta("minimap_icon", "objective")), UiSkin.MM_OBJECTIVE))
			var is_poi := group_name == "minimap_poi"
			if not is_poi and n2.global_position.distance_squared_to(_center) > radius * radius:
				continue
			_blip_pos[n] = n2.global_position
			_blip_kind[n] = kind
			_blip_rot[n] = n2.global_rotation
			n += 1
	blip_count = n


## World position -> minimap local position (also returns whether it is inside the screen).
func world_to_map(p: Vector2) -> Vector2:
	var rel := (p - _center) / (WORLD_PER_PX * zoom_level)
	if rotate_with_player:
		rel = rel.rotated(-_heading - PI / 2.0)
	return size * 0.5 + rel


func _draw() -> void:
	var t0 := Time.get_ticks_usec()
	var half := size * 0.5
	draw_rect(Rect2(Vector2.ZERO, size), Color8(0x10, 0x10, 0x14))
	var rot := (-_heading - PI / 2.0) if rotate_with_player else 0.0
	if _map_tex != null:
		var scale_f := 1.0 / zoom_level
		var xform := Transform2D(rot, Vector2(scale_f, scale_f), 0.0, half) * Transform2D(0.0, -_center / WORLD_PER_PX)
		draw_set_transform_matrix(xform)
		draw_texture(_map_tex, Vector2.ZERO)
		draw_set_transform_matrix(Transform2D.IDENTITY)
	var flash := fmod(_time, 0.5) < 0.25
	var clip := Rect2(Vector2(-4, -4), size + Vector2(8, 8))
	for i in blip_count:
		var p := world_to_map(_blip_pos[i])
		var kind := _blip_kind[i]
		var is_poi := kind != UiSkin.MM_CAR and kind != UiSkin.MM_CAR + 100 and kind != UiSkin.MM_POLICE
		if not clip.has_point(p):
			if not is_poi:
				continue
			p = _clamp_to_rim(p) # POIs stick to the rim when off-screen
		var tint := Color.WHITE
		var icon_idx := kind
		if kind == UiSkin.MM_CAR + 100:
			icon_idx = UiSkin.MM_CAR
			tint = Color(0.6, 0.6, 0.62) # civilian traffic: grey
		elif kind == UiSkin.MM_POLICE:
			tint = Color(1.0, 0.35, 0.3) if flash else Color(0.4, 0.55, 1.0)
		var tex: Texture2D = _icons[icon_idx]
		var pos := (p - Vector2(4, 4)).round()
		draw_texture(tex, pos, tint)
	# Player arrow (fixed pointing up when rotating; otherwise drawn with the heading).
	var arrow_rot := -PI / 2.0 if rotate_with_player else _heading
	draw_set_transform(half.round(), arrow_rot, Vector2.ONE)
	draw_texture(_icons[UiSkin.MM_PLAYER], Vector2(-4, -4))
	draw_set_transform_matrix(Transform2D.IDENTITY)
	# North marker on the rim and zoom label.
	var north := Vector2(0, -1).rotated(rot) * (minf(half.x, half.y) - 6.0)
	var npos := (half + north - Vector2(3, 5)).round()
	draw_rect(Rect2(npos - Vector2(1, 1), Vector2(8, 12)), Color(0, 0, 0, 0.6))
	draw_string(_font, npos + Vector2(0, 8), tr("MINIMAP_NORTH"), HORIZONTAL_ALIGNMENT_LEFT, -1, UiSkin.TEXT_SIZE, Color8(0xFF, 0xD4, 0x3A))
	draw_string(_font, Vector2(size.x - 14, size.y - 2), "%dx" % roundi(zoom_level), HORIZONTAL_ALIGNMENT_LEFT, -1, UiSkin.TEXT_SIZE, Color(1, 1, 1, 0.8))
	last_cost_ms += float(Time.get_ticks_usec() - t0) / 1000.0


func _clamp_to_rim(p: Vector2) -> Vector2:
	var half := size * 0.5
	var d := p - half
	var k := maxf(absf(d.x) / maxf(half.x - 5.0, 1.0), absf(d.y) / maxf(half.y - 5.0, 1.0))
	return half + d / maxf(k, 1.0)
