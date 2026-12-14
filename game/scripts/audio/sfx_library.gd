extends RefCounted
## Audio utilities: guarded stream loading, bus selection with fallback and playback with variation.
## Files and buses are defined in docs/audio/AUDIO_DIRECTION.md (Audio team).
## If a file is missing nothing breaks: there is simply no sound.

const SFX_DIR := "res://assets/audio/sfx/"
const ENGINE_LOOP := SFX_DIR + "sfx_engine_loop.tres"
const CAR_COLLISION := SFX_DIR + "sfx_car_collision.tres"
const SALE_CASH := SFX_DIR + "sfx_sale_cash.tres"
const ORDER_NOTIFY := SFX_DIR + "sfx_order_notify.tres"
const POLICE_SIREN_LOOP := SFX_DIR + "sfx_police_siren_loop.tres"
# Sprint 2 (AUDIO_DIRECTION §5b). Optional: a missing file just means no sound.
const AMB_TRAFFIC_LOOP := "res://assets/audio/ambience/amb_traffic_loop.tres" # Ambience bus, loop, -18..-6 dB by density
const SHOP_DOOR_BELL := SFX_DIR + "sfx_shop_door_bell.tres" # SFX bus, 2D, max_distance 400 (shops: later)
const CASH_REGISTER := SFX_DIR + "sfx_cash_register.tres" # SFX bus, 2D, max_distance 400 (shops: later)
const FIRETRUCK_SIREN_LOOP := SFX_DIR + "sfx_firetruck_siren_loop.tres" # Police bus, 2D, max_distance 1600 (later)
const AMBULANCE_SIREN_LOOP := SFX_DIR + "sfx_ambulance_siren_loop.tres" # Police bus, 2D, max_distance 1600 (later)
const SFX_CAR_HORN := SFX_DIR + "sfx_car_horn.tres" # Vehicles bus, 2D, max_distance 700 (NPC cars; at most 2 at once)
const HORN_MAX_DISTANCE := 700.0
const SHOP_MAX_DISTANCE := 400.0
const EMERGENCY_MAX_DISTANCE := 1600.0

const BUS_MASTER := "Master"
const BUS_SFX := "SFX"
const BUS_VEHICLES := "Vehicles"
const BUS_POLICE := "Police"
const BUS_UI := "UI"
const BUS_AMBIENCE := "Ambience"

# 2D positional (AUDIO_DIRECTION §3)
const MAX_DISTANCE := 900.0
const ATTENUATION := 1.5
const SFX_GROUP := "sfx" # all SFX players join this group so they can be stopped on quit

# UI sounds (UI bus, non-positional, keep playing while the game is paused)
const UI_DIR := "res://assets/audio/ui/"
const UI_CLICK := UI_DIR + "ui_click.tres"
const UI_FOCUS := UI_DIR + "ui_focus.tres"
const UI_BACK := UI_DIR + "ui_back.tres"
const UI_WKC_GAIN := UI_DIR + "ui_wkc_gain.tres"
const UI_WANTED_UP := UI_DIR + "ui_wanted_up.tres"
const UI_PHONE_VIBRATE := UI_DIR + "ui_phone_vibrate.tres" # registered; used by the phone slot

# Cache of loaded streams (a variable, not a const preload, so it can be cleared on quit).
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


## Non-positional looping player (forces looping on WAV streams). Null if the file is missing.
static func make_loop_player(path: String, bus_name: String) -> AudioStreamPlayer:
	var p := make_player(path, bus_name)
	if p != null and p.stream is AudioStreamWAV:
		var wav := p.stream as AudioStreamWAV
		if wav.loop_mode == AudioStreamWAV.LOOP_DISABLED:
			var wav_copy := wav.duplicate() as AudioStreamWAV
			wav_copy.loop_mode = AudioStreamWAV.LOOP_FORWARD
			wav_copy.loop_begin = 0
			wav_copy.loop_end = _wav_frames(wav_copy)
			p.stream = wav_copy
	return p


static func _wav_frames(wav: AudioStreamWAV) -> int:
	var bytes_per_sample := 2 if wav.format == AudioStreamWAV.FORMAT_16_BITS else 1
	var channels := 2 if wav.stereo else 1
	return wav.data.size() / (bytes_per_sample * channels)


## Positional player for shops (max_distance 400) — door bell / cash register.
static func make_shop_player(path: String) -> AudioStreamPlayer2D:
	var p := make_player_2d(path, BUS_SFX)
	if p != null:
		p.max_distance = SHOP_MAX_DISTANCE
	return p


## Positional siren for emergency vehicles (max_distance 1600) — fire truck / ambulance.
static func make_emergency_siren(path: String) -> AudioStreamPlayer2D:
	var p := make_player_2d(path, BUS_POLICE)
	if p != null:
		p.max_distance = EMERGENCY_MAX_DISTANCE
	return p


## Anti-repetition variation (AUDIO_DIRECTION §4): pitch ±pitch_range, volume between -vol_range_db and 0 dB.
static func vary(player: Node, base_volume_db: float = 0.0, pitch_range: float = 0.06, vol_range_db: float = 2.0) -> void:
	var pitch := randf_range(1.0 - pitch_range, 1.0 + pitch_range)
	var vol := base_volume_db + randf_range(-vol_range_db, 0.0)
	if player is AudioStreamPlayer2D:
		(player as AudioStreamPlayer2D).pitch_scale = pitch
		(player as AudioStreamPlayer2D).volume_db = vol
	elif player is AudioStreamPlayer:
		(player as AudioStreamPlayer).pitch_scale = pitch
		(player as AudioStreamPlayer).volume_db = vol


## Stops all players in the "sfx" group, releases their streams and clears the cache.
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


## Positional one-shot that frees itself when finished.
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


## Non-positional (UI) one-shot that frees itself when finished.
static func play_ui(parent: Node, path: String, base_volume_db: float = 0.0, bus_name: String = BUS_UI) -> void:
	if parent == null or not parent.is_inside_tree():
		return
	var p := make_player(path, bus_name)
	if p == null:
		return
	p.process_mode = Node.PROCESS_MODE_ALWAYS # menus play clicks while the tree is paused
	parent.add_child(p)
	vary(p, base_volume_db, 0.05, 2.0)
	p.finished.connect(p.queue_free)
	p.play()
