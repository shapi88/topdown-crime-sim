extends RefCounted
## Base de dados de matérias-primas e produtos — IDs e números do docs/design/GDD_MVP.md (§3.1 e §3.2).
## Sprint 1: só "prod_erva" está ativo. Tier 2/3 ficam preparados; basta pôr "enabled": true
## (ou desbloquear via upgrade/reputação) para os ativar.
## HOOK DADOS: migrar para JSON/.tres em res://data/ quando essa pasta existir (GDD §8).
## HOOK ARTE: ícones de produto em res://assets/art/ui/icons/<id>.png

const PACKAGING_UNIT_COST := 3 # mat_saco: pack de 5 por 15 -> 3 por unidade

const MATERIALS: Dictionary = {
	"mat_folha": {"name": "Sementes / Folha Bruta", "cost": 20, "tier": 1, "source": "Fornecedor do Cais"},
	"mat_solvente": {"name": "Solvente Industrial", "cost": 45, "tier": 2, "source": "Fornecedor do Cais"},
	"mat_cristal": {"name": "Reagente Portuário", "cost": 90, "tier": 3, "source": "Sindicato do Cais (Rep. ≥ 20)"},
	"mat_saco": {"name": "Pack de Embalagens (×5)", "cost": 15, "tier": 0, "source": "Fornecedor do Cais"},
}

const PRODUCTS: Dictionary = {
	"prod_erva": {
		"name": "Erva do Cais",
		"tier": 1,
		"ingredients": {"mat_folha": 1},
		"production_time": 8.0,
		"yield": 1,
		"base_price": 45,
		"packaged_price": 60,
		"heat_per_sale": 5.0,
		"unlock": "inicio",
		"enabled": true,
	},
	"prod_ferrugem": {
		"name": "Pó de Ferrugem",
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
		"name": "Gelo de Porto",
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


static func display_name(id: String) -> String:
	return str(get_product(id).get("name", id))


static func production_time(id: String) -> float:
	return float(get_product(id).get("production_time", 8.0))


static func yield_amount(id: String) -> int:
	return int(get_product(id).get("yield", 1))


static func heat_per_sale(id: String) -> float:
	return float(get_product(id).get("heat_per_sale", 0.0))


static func sale_price(id: String, packaged: bool = true) -> int:
	var key := "packaged_price" if packaged else "base_price"
	return int(get_product(id).get(key, 0))


## Custo de um ciclo de produção já embalado: ingredientes + 1 embalagem por unidade.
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
