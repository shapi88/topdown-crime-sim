extends RefCounted
## Utilitários de áudio: carregamento protegido de streams, escolha de bus com fallback e reprodução com variação.
## Ficheiros e buses definidos em docs/audio/AUDIO_DIRECTION.md (equipa de Áudio).
## Se um ficheiro faltar, nada rebenta: simplesmente não há som.

const SFX_DIR := "res://assets/audio/sfx/"
const ENGINE_LOOP := SFX_DIR + "sfx_engine_loop.tres"
const CAR_COLLISION := SFX_DIR + "sfx_car_collision.tres"
const SALE_CASH := SFX_DIR + "sfx_sale_cash.tres"
const ORDER_NOTIFY := SFX_DIR + "sfx_order_notify.tres"
const POLICE_SIREN_LOOP := SFX_DIR + "sfx_police_siren_loop.tres"

const BUS_MASTER := "Master"
const BUS_SFX := "SFX"
const BUS_VEHICLES := "Vehicles"
const BUS_POLICE := "Police"
const BUS_UI := "UI"

# Posicional 2D (AUDIO_DIRECTION §3)
const MAX_DISTANCE := 900.0
const ATTENUATION := 1.5
const SFX_GROUP := "sfx" # todos os leitores de SFX ficam neste grupo para serem parados ao sair

# Cache de streams carregados (variável, não const preload, para poder ser limpa ao sair).
static var _cache: Dictionary = {}


static func load_stream(path: String) -> AudioStream:
	if _cache.has(path):
		return _cache[path] as AudioStream
	if not ResourceLoader.exists(path):
		return null
	var res: Resource = load(path)
	if res is AudioStream:
		_cache[path] = res
		return res as AudioStream
	return null


static func clear_cache() -> void:
	_cache.clear()


static func bus_or_master(bus_name: String) -> StringName:
	if AudioServer.get_bus_index(bus_name) >= 0:
		return StringName(bus_name)
	return &"Master"


static func make_player_2d(path: String, bus_name: String) -> AudioStreamPlayer2D:
	var stream := load_stream(path)
	if stream == null:
		return null
	var p := AudioStreamPlayer2D.new()
	p.add_to_group(SFX_GROUP)
	p.stream = stream
	p.bus = bus_or_master(bus_name)
	p.max_distance = MAX_DISTANCE
	p.attenuation = ATTENUATION
	return p


static func make_player(path: String, bus_name: String) -> AudioStreamPlayer:
	var stream := load_stream(path)
	if stream == null:
		return null
	var p := AudioStreamPlayer.new()
	p.add_to_group(SFX_GROUP)
	p.stream = stream
	p.bus = bus_or_master(bus_name)
	return p


## Variação anti-repetição (AUDIO_DIRECTION §4): pitch ±pitch_range, volume entre -vol_range_db e 0 dB.
static func vary(player: Node, base_volume_db: float = 0.0, pitch_range: float = 0.06, vol_range_db: float = 2.0) -> void:
	var pitch := randf_range(1.0 - pitch_range, 1.0 + pitch_range)
	var vol := base_volume_db + randf_range(-vol_range_db, 0.0)
	if player is AudioStreamPlayer2D:
		(player as AudioStreamPlayer2D).pitch_scale = pitch
		(player as AudioStreamPlayer2D).volume_db = vol
	elif player is AudioStreamPlayer:
		(player as AudioStreamPlayer).pitch_scale = pitch
		(player as AudioStreamPlayer).volume_db = vol


## Para todos os leitores do grupo "sfx", larga os streams e limpa a cache.
static func stop_all(tree: SceneTree) -> void:
	if tree == null:
		return
	for node in tree.get_nodes_in_group(SFX_GROUP):
		if node is AudioStreamPlayer:
			(node as AudioStreamPlayer).stop()
			(node as AudioStreamPlayer).stream = null
		elif node is AudioStreamPlayer2D:
			(node as AudioStreamPlayer2D).stop()
			(node as AudioStreamPlayer2D).stream = null
		elif node is AudioStreamPlayer3D:
			(node as AudioStreamPlayer3D).stop()
			(node as AudioStreamPlayer3D).stream = null
	clear_cache()


## One-shot posicional que se liberta sozinho no fim.
static func play_at(parent: Node, path: String, bus_name: String, position: Vector2, base_volume_db: float = 0.0) -> void:
	if parent == null or not parent.is_inside_tree():
		return
	var p := make_player_2d(path, bus_name)
	if p == null:
		return
	parent.add_child(p)
	p.global_position = position
	vary(p, base_volume_db)
	p.finished.connect(p.queue_free)
	p.play()


## One-shot não posicional (UI) que se liberta sozinho no fim.
static func play_ui(parent: Node, path: String, base_volume_db: float = 0.0, bus_name: String = BUS_UI) -> void:
	if parent == null or not parent.is_inside_tree():
		return
	var p := make_player(path, bus_name)
	if p == null:
		return
	parent.add_child(p)
	vary(p, base_volume_db, 0.05, 2.0)
	p.finished.connect(p.queue_free)
	p.play()
