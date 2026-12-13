extends RefCounted
## Read-only access to the tunable economy data in res://data/*.json (materials, market, shops).
## QA can tune these files without opening any scene. The files are parsed once and cached.
## Exports include them through include_filter="*.json" in export_presets.cfg.

const MATERIALS_PATH := "res://data/materials.json"
const MARKET_PATH := "res://data/market.json"
const SHOPS_PATH := "res://data/shops.json"

static var _cache: Dictionary = {}


static func load_json(path: String) -> Dictionary:
	if _cache.has(path):
		return _cache[path] as Dictionary
	var data: Dictionary = {}
	if FileAccess.file_exists(path):
		var parsed: Variant = JSON.parse_string(FileAccess.get_file_as_string(path))
		if parsed is Dictionary:
			data = parsed
		else:
			push_error("Economy data is not a JSON object: %s" % path)
	else:
		push_error("Economy data file is missing: %s" % path)
	_cache[path] = data
	return data


static func clear_cache() -> void:
	_cache.clear()


static func materials() -> Dictionary:
	return load_json(MATERIALS_PATH)


static func market() -> Dictionary:
	return load_json(MARKET_PATH)


static func shops() -> Dictionary:
	return load_json(SHOPS_PATH)


static func section(data: Dictionary, key: String) -> Dictionary:
	var value: Variant = data.get(key, {})
	return value if value is Dictionary else {}


static func item(id: String) -> Dictionary:
	return section(section(materials(), "items"), id)


static func grow_config() -> Dictionary:
	return section(materials(), "grow")


static func customers_config() -> Dictionary:
	return section(market(), "customers")


static func shop_config(shop_id: String) -> Dictionary:
	return section(section(shops(), "shops"), shop_id)


## Translated short UI label of an item (falls back to the ID).
static func item_label(id: String) -> String:
	var key := str(item(id).get("label_key", ""))
	return TranslationServer.translate(key) if key != "" else id


static func item_description(id: String) -> String:
	var key := str(item(id).get("desc_key", ""))
	return TranslationServer.translate(key) if key != "" else ""


static func is_fixture(id: String) -> bool:
	return str(item(id).get("type", "")) == "fixture"


## Starting kit added on a new game (e.g. 2 bags of soil, ECONOMY §1.2).
static func starting_kit() -> Dictionary:
	return section(materials(), "starting_kit")
