extends RefCounted
## Database of raw materials and products — IDs and numbers from docs/design/GDD_MVP.md (§3.1 and §3.2).
## Sprint 1: only "prod_erva" is enabled. Tier 2/3 are prepared; set "enabled": true
## (or unlock via upgrade/reputation) to activate them.
## The IDs are stable data identifiers (also used by saves) and are intentionally not translated;
## player-facing names and sources are translation keys ("name_key" / "source_key") resolved through the TranslationServer.
## DATA HOOK: migrate to JSON/.tres in res://data/ once that folder exists (GDD §8).
## ART HOOK: product icons at res://assets/art/ui/icons/<id>.png

const PACKAGING_UNIT_COST := 3 # mat_saco: pack of 5 for 15 -> 3 per unit

const MATERIALS: Dictionary = {
	"mat_folha": {"name_key": "MAT_LEAF", "cost": 20, "tier": 1, "source_key": "SOURCE_DOCK_SUPPLIER"},
	"mat_solvente": {"name_key": "MAT_SOLVENT", "cost": 45, "tier": 2, "source_key": "SOURCE_DOCK_SUPPLIER"},
	"mat_cristal": {"name_key": "MAT_REAGENT", "cost": 90, "tier": 3, "source_key": "SOURCE_DOCK_SYNDICATE"},
	"mat_saco": {"name_key": "MAT_PACKAGING", "cost": 15, "tier": 0, "source_key": "SOURCE_DOCK_SUPPLIER"},
}

const PRODUCTS: Dictionary = {
	"prod_erva": {
		"name_key": "PRODUCT_HERB",
		"tier": 1,
		"ingredients": {"mat_folha": 1},
		"production_time": 8.0,
		"yield": 1,
		"base_price": 45,
		"packaged_price": 60,
		"heat_per_sale": 5.0,
		"unlock": "start",
		"enabled": true,
	},
	"prod_ferrugem": {
		"name_key": "PRODUCT_RUST",
		"tier": 2,
		"ingredients": {"mat_folha": 1, "mat_solvente": 1},
		"production_time": 14.0,
		"yield": 1,
		"base_price": 120,
		"packaged_price": 155,
		"heat_per_sale": 12.0,
		"unlock": "upg_bancada_2",
		"enabled": false,
	},
	"prod_gelo": {
		"name_key": "PRODUCT_ICE",
		"tier": 3,
		"ingredients": {"mat_solvente": 1, "mat_cristal": 1},
		"production_time": 20.0,
		"yield": 1,
		"base_price": 240,
		"packaged_price": 310,
		"heat_per_sale": 22.0,
		"unlock": "rep_sindicato_20",
		"enabled": false,
	},
}


static func get_product(id: String) -> Dictionary:
	if PRODUCTS.has(id):
		return PRODUCTS[id]
	return {}


static func is_enabled(id: String) -> bool:
	return bool(get_product(id).get("enabled", false))


static func enabled_products() -> Array[String]:
	var ids: Array[String] = []
	for id: String in PRODUCTS.keys():
		if is_enabled(id):
			ids.append(id)
	return ids


## Translated product name (static context: no Object.tr(), so we ask the TranslationServer directly).
static func display_name(id: String) -> String:
	var key := str(get_product(id).get("name_key", ""))
	return TranslationServer.translate(key) if key != "" else id


## Translated raw-material name.
static func material_name(id: String) -> String:
	var key := str((MATERIALS.get(id, {}) as Dictionary).get("name_key", ""))
	return TranslationServer.translate(key) if key != "" else id


## Translated supplier / source of a raw material.
static func material_source(id: String) -> String:
	var key := str((MATERIALS.get(id, {}) as Dictionary).get("source_key", ""))
	return TranslationServer.translate(key) if key != "" else ""


static func production_time(id: String) -> float:
	return float(get_product(id).get("production_time", 8.0))


static func yield_amount(id: String) -> int:
	return int(get_product(id).get("yield", 1))


static func heat_per_sale(id: String) -> float:
	return float(get_product(id).get("heat_per_sale", 0.0))


static func sale_price(id: String, packaged: bool = true) -> int:
	var key := "packaged_price" if packaged else "base_price"
	return int(get_product(id).get(key, 0))


## Cost of one packaged production cycle: ingredients + 1 packaging per unit.
static func batch_cost(id: String) -> int:
	var product := get_product(id)
	if product.is_empty():
		return 0
	var total := 0
	var ingredients: Dictionary = product.get("ingredients", {})
	for mat_id: String in ingredients.keys():
		var mat: Dictionary = MATERIALS.get(mat_id, {})
		total += int(mat.get("cost", 0)) * int(ingredients[mat_id])
	total += PACKAGING_UNIT_COST * yield_amount(id)
	return total


static func empty_product_dict() -> Dictionary:
	var d := {}
	for id: String in PRODUCTS.keys():
		d[id] = 0
	return d


static func empty_material_dict() -> Dictionary:
	var d := {}
	for id: String in MATERIALS.keys():
		d[id] = 0
	return d
