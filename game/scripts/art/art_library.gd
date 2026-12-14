extends RefCounted
## Safe access to the Sprint 1 art assets (native ImageTexture .tres, see docs/art/ART_DIRECTION.md §5).
## All sprites face RIGHT (+X). Returns null if the file does not exist,
## in which case each entity keeps its procedural fallback visual.

const PLAYER := "res://assets/art/sprites/player_topdown.tres" # 128×32, 4 frames
const NPC_CLIENT := "res://assets/art/sprites/npc_client.tres" # 64×32, 2 frames
const SEDAN := "res://assets/art/vehicles/car_sedan_player.tres" # 192×32, 3 damage frames
const HUD_ICONS := "res://assets/art/ui/hud_icons.tres" # 160×32, 5 icons
const TILESET := "res://assets/art/tiles/docas_velhas_tileset.tres" # 256×128, 8×4 tiles of 32 px
# Sprint 2 (ART_DIRECTION §9, branch art/sprint2). Optional: missing files fall back to procedural visuals.
const NPC_CIVILIANS := "res://assets/art/sprites/npc_civilians.tres" # 128×128, hframes 4 (walk) × vframes 4 (variants)
const CAR_CIVILIAN := "res://assets/art/vehicles/car_civilian.tres" # 192×96, hframes 3 (damage) × vframes 3 (colours)
const CAR_TAXI := "res://assets/art/vehicles/car_taxi.tres" # 192×32, hframes 3 (damage)
const VAN_WHALE := "res://assets/art/vehicles/van_whale.tres" # 240×32, hframes 3 (damage), 80 px long

const ICON_MONEY := 0
const ICON_PRODUCT := 1
const ICON_STAR_ON := 2
const ICON_STAR_OFF := 3
const ICON_PHONE := 4


static func load_texture(path: String) -> Texture2D:
	if not ResourceLoader.exists(path):
		return null
	var res: Resource = load(path)
	if res is Texture2D:
		return res as Texture2D
	return null


static func exists(path: String) -> bool:
	return ResourceLoader.exists(path)


static func atlas(texture: Texture2D, index: int, frame_size: Vector2) -> AtlasTexture:
	var a := AtlasTexture.new()
	a.atlas = texture
	a.region = Rect2(Vector2(frame_size.x * index, 0.0), frame_size)
	return a


static func hud_icon(index: int) -> AtlasTexture:
	var tex := load_texture(HUD_ICONS)
	if tex == null:
		return null
	return atlas(tex, index, Vector2(32, 32))
