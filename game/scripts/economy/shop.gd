extends "res://scripts/interactables/interactable.gd"
## Reusable shop (docs/design/SYSTEM_ECONOMY_MARKET.md §1.2 and §5). The shop_id selects the entry in
## res://data/shops.json (items and daily stock); prices come from res://data/materials.json.
## Interacting opens the buy menu (scripts/ui/shop_menu.gd): keyboard, mouse and gamepad.
## Purchases are atomic: stock, cash and carry limits are all checked first, then cash, stock and inventory
## change in one step. A re-entrancy lock and a press cooldown in the menu stop double purchases.
## ART: building block from res://assets/art/tiles/buildings_commerce.tres (ART_DIRECTION §9), procedural fallback.
## AUDIO: sfx_shop_door_bell.tres on entry, sfx_cash_register.tres on purchase (SFX bus, 2D, max_distance 400).
## SAVE: group "saveable", save_key = shop_id, e.g. "shop_chandlery" (stock). Minimap: group "minimap_poi", poi_type "shop".

const EconomyData := preload("res://scripts/economy/economy_data.gd")
const ArtLibrary := preload("res://scripts/art/art_library.gd")
const SfxLibrary := preload("res://scripts/audio/sfx_library.gd")
const ShopMenu := preload("res://scripts/ui/shop_menu.gd")

const BUILDINGS_COMMERCE := "res://assets/art/tiles/buildings_commerce.tres" # 288×96, 3 blocks of 96×96
const PRODUCTION_ICONS := "res://assets/art/ui/production_icons.tres" # 256×32, 8 icons of 32×32
const DOOR_BELL := "res://assets/audio/sfx/sfx_shop_door_bell.tres"
const CASH_REGISTER := "res://assets/audio/sfx/sfx_cash_register.tres"
const SFX_MAX_DISTANCE := 400.0
const BLOCK_SIZE := 96.0
const BLOCK_DOOR := Vector2(48, 84) # door centre inside a block (ART_DIRECTION §9)

enum Result { OK, INVALID, NO_STOCK, NO_CASH, NO_SPACE, CLOSED, BUSY }

@export var shop_id: String = "shop_chandlery"
## Block index in buildings_commerce.tres (0 = grow shop); -1 draws a procedural storefront.
@export var building_block: int = -1
## True when the building is south of the entrance (door on its north wall, e.g. the Dock Supplier).
@export var building_below: bool = false
## Accent colour of the procedural storefront / sign.
@export var sign_color: Color = Color(0.3, 0.75, 0.35)

var save_key: String = ""
var poi_type: String = "shop"
var stock: Dictionary = {} # item_id -> purchases left today
var _buying: bool = false
var _menu: CanvasLayer = null
var _building_tex: Texture2D = null
var _icons_tex: Texture2D = null
var _bell: AudioStreamPlayer2D = null
var _register: AudioStreamPlayer2D = null
var _time: float = 0.0


func _ready() -> void:
	save_key = shop_id # IDs already start with "shop_"
	if display_name == "":
		display_name = str(EconomyData.shop_config(shop_id).get("name_key", shop_id))
	_setup_interactable()
	add_to_group("saveable")
	add_to_group("minimap_poi")
	add_to_group("shops")
	set_meta("poi_type", poi_type)
	restock()
	_building_tex = ArtLibrary.load_texture(BUILDINGS_COMMERCE)
	_icons_tex = ArtLibrary.load_texture(PRODUCTION_ICONS)
	_bell = _make_sfx(DOOR_BELL)
	_register = _make_sfx(CASH_REGISTER)
	_make_world_label(get_display_name(), -40.0 if building_below else -BLOCK_SIZE - 32.0, Color(0.75, 1, 0.75))
	if has_node("/root/DayClock"):
		DayClock.day_started.connect(_on_day_started)
	queue_redraw()


func _make_sfx(path: String) -> AudioStreamPlayer2D:
	var p := SfxLibrary.make_player_2d(path, SfxLibrary.BUS_SFX)
	if p == null:
		return null
	p.max_distance = SFX_MAX_DISTANCE
	add_child(p)
	return p


func _play(p: AudioStreamPlayer2D) -> void:
	if p == null or not p.is_inside_tree():
		return
	SfxLibrary.vary(p, 0.0, 0.04, 1.5)
	p.play()


# --- Data -----------------------------------------------------------------

func item_ids() -> Array[String]:
	var ids: Array[String] = []
	var items: Variant = EconomyData.shop_config(shop_id).get("items", [])
	if items is Array:
		for entry: Variant in items:
			if entry is Dictionary:
				ids.append(str((entry as Dictionary).get("id", "")))
	return ids


func _stock_max(item_id: String) -> int:
	var items: Variant = EconomyData.shop_config(shop_id).get("items", [])
	if items is Array:
		for entry: Variant in items:
			if entry is Dictionary and str((entry as Dictionary).get("id", "")) == item_id:
				return int((entry as Dictionary).get("stock", 0))
	return 0


func restock() -> void:
	stock.clear()
	for id in item_ids():
		stock[id] = _stock_max(id)


func price_of(item_id: String) -> int:
	return int(EconomyData.item(item_id).get("price", 0))


func is_closed() -> bool:
	return has_node("/root/Market") and bool(Market.is_shop_closed(shop_id))


## Units the player owns of an item; fixtures also count what is installed at the grow station.
func owned(item_id: String) -> int:
	var total := GameState.get_material(item_id)
	if EconomyData.is_fixture(item_id) and is_inside_tree():
		for station in get_tree().get_nodes_in_group("grow_station"):
			total += int(station.call("installed_count", item_id))
	return total


## How many more purchases of item_id fit in the carry/fixture limits.
func space_for(item_id: String) -> int:
	var item := EconomyData.item(item_id)
	var pack := maxi(int(item.get("pack", 1)), 1)
	if EconomyData.is_fixture(item_id):
		return maxi(int(item.get("max_owned", 0)) - owned(item_id), 0)
	return floori(float(maxi(int(item.get("max_carry", 0)) - GameState.get_material(item_id), 0)) / float(pack))


## Validation only (no side effects).
func check_purchase(item_id: String, qty: int) -> Result:
	if is_closed():
		return Result.CLOSED
	if qty <= 0 or not stock.has(item_id) or EconomyData.item(item_id).is_empty():
		return Result.INVALID
	if int(stock[item_id]) < qty:
		return Result.NO_STOCK
	if space_for(item_id) < qty:
		return Result.NO_SPACE
	if GameState.money < price_of(item_id) * qty:
		return Result.NO_CASH
	return Result.OK


## Atomic purchase: everything is validated first, then cash, stock and inventory change together.
func buy(item_id: String, qty: int = 1) -> Result:
	if _buying:
		return Result.BUSY
	_buying = true
	var result := check_purchase(item_id, qty)
	if result == Result.OK:
		var cost := price_of(item_id) * qty
		if GameState.spend_money(cost):
			var pack := maxi(int(EconomyData.item(item_id).get("pack", 1)), 1)
			stock[item_id] = int(stock[item_id]) - qty
			GameState.add_material(item_id, qty * pack)
			_play(_register)
			GameState.push_notification(tr("NOTIF_SHOP_BOUGHT") % [qty, EconomyData.item_label(item_id), GameState.format_money(cost)], "money")
		else:
			result = Result.NO_CASH
	_buying = false
	return result


static func result_key(result: Result) -> String:
	match result:
		Result.OK:
			return "SHOP_RESULT_OK"
		Result.NO_STOCK:
			return "SHOP_RESULT_NO_STOCK"
		Result.NO_CASH:
			return "SHOP_RESULT_NO_CASH"
		Result.NO_SPACE:
			return "SHOP_RESULT_NO_SPACE"
		Result.CLOSED:
			return "SHOP_RESULT_CLOSED"
		Result.BUSY:
			return "SHOP_RESULT_BUSY"
	return "SHOP_RESULT_INVALID"


## Icon of an item from production_icons.tres (null if the art is missing).
func item_icon(item_id: String) -> Texture2D:
	var index := int(EconomyData.item(item_id).get("icon", -1))
	if _icons_tex == null or index < 0:
		return null
	return ArtLibrary.atlas(_icons_tex, index, Vector2(32, 32))


# --- Interaction ----------------------------------------------------------

func get_prompt(_player: Node) -> String:
	if is_closed():
		return tr("PROMPT_SHOP_CLOSED") % get_display_name()
	return tr("PROMPT_SHOP_ENTER") % [GameState.key_label("interact"), get_display_name()]


func interact(_player: Node) -> void:
	if is_closed():
		GameState.push_notification(tr("PROMPT_SHOP_CLOSED") % get_display_name(), "warning")
		return
	open_menu()


func open_menu() -> CanvasLayer:
	if _menu != null and is_instance_valid(_menu):
		return _menu
	_play(_bell)
	_menu = ShopMenu.new()
	get_tree().root.add_child(_menu)
	_menu.call("open", self)
	return _menu


func is_menu_open() -> bool:
	return _menu != null and is_instance_valid(_menu)


func _on_day_started(_day: int) -> void:
	restock()


# --- Save hooks -----------------------------------------------------------

func get_save_state() -> Dictionary:
	return {"stock": stock.duplicate()}


func load_save_state(d: Dictionary) -> void:
	restock()
	var s: Variant = d.get("stock", {})
	if s is Dictionary:
		for id: String in (s as Dictionary).keys():
			if stock.has(id):
				stock[id] = clampi(int((s as Dictionary)[id]), 0, _stock_max(id))


# --- Drawing --------------------------------------------------------------

func _process(delta: float) -> void:
	_time += delta
	if fmod(_time, 0.25) < delta:
		queue_redraw()


func _draw() -> void:
	# The node sits on the sidewalk at the door. Art blocks face south (facade at the bottom, door at (48, 84)),
	# so the block is drawn above the node; a building to the south gets a procedural storefront below the node.
	if building_below:
		_draw_storefront(Vector2(-BLOCK_SIZE * 0.5, 16.0), true)
	elif _building_tex != null and building_block >= 0:
		var src := Rect2(Vector2(BLOCK_SIZE * building_block, 0), Vector2(BLOCK_SIZE, BLOCK_SIZE))
		draw_texture_rect_region(_building_tex, Rect2(Vector2(-BLOCK_SIZE * 0.5, -BLOCK_SIZE - 12.0), Vector2(BLOCK_SIZE, BLOCK_SIZE)), src)
	else:
		_draw_storefront(Vector2(-BLOCK_SIZE * 0.5, -48.0), false)
	var pulse := 0.35 + 0.2 * sin(_time * 3.0)
	draw_arc(Vector2.ZERO, 26.0, 0.0, TAU, 32, Color(sign_color, pulse), 2.0)
	if is_closed():
		draw_line(Vector2(-12, -12), Vector2(12, 12), Color(1, 0.3, 0.3), 3.0)
		draw_line(Vector2(-12, 12), Vector2(12, -12), Color(1, 0.3, 0.3), 3.0)


## Procedural storefront (fallback): wall, striped awning, door and two windows, 96 px wide and 36 px tall.
func _draw_storefront(origin: Vector2, awning_on_top: bool) -> void:
	draw_rect(Rect2(origin, Vector2(BLOCK_SIZE, 36)), Color(0.2, 0.18, 0.17))
	draw_rect(Rect2(origin + Vector2(0, 2), Vector2(BLOCK_SIZE, 32)), Color(0.55, 0.5, 0.42))
	var awning_y := 0.0 if awning_on_top else 26.0
	for i in 6:
		draw_rect(Rect2(origin + Vector2(i * 16.0, awning_y), Vector2(16, 10)), sign_color if i % 2 == 0 else Color(0.92, 0.9, 0.82))
	var door_y := 0.0 if awning_on_top else 10.0
	draw_rect(Rect2(origin + Vector2(36, door_y + 10.0), Vector2(24, 16)), Color(0.18, 0.13, 0.1))
	draw_rect(Rect2(origin + Vector2(8, door_y + 12.0), Vector2(22, 12)), Color(0.55, 0.75, 0.85, 0.8))
	draw_rect(Rect2(origin + Vector2(66, door_y + 12.0), Vector2(22, 12)), Color(0.55, 0.75, 0.85, 0.8))
