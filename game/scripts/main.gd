extends Node2D
## Main scene of the prototype: Docas Velhas + player + vehicles + production station + sale point + HUD.
## Controls the global day/night colour (CanvasModulate).
## AUDIO: siren sfx_police_siren_loop.tres (Police bus), quiet, at wanted level ≥ 2 (there are no patrol cars yet).
## AUDIO HOOK: day/night urban ambience and dynamic music by wanted level (AudioStreamPlayer on the "Music" bus).

const DAY_COLOR := Color(1, 1, 1)
const NIGHT_COLOR := Color(0.42, 0.47, 0.72)
const SfxLibrary := preload("res://scripts/audio/sfx_library.gd")
const SIREN_MIN_LEVEL := 2
const SIREN_DB_LEVEL_2 := -20.0
const SIREN_DB_LEVEL_3 := -13.0
const SIREN_FADE := 1.5 # fade speed (exponential interpolation)

var _siren: AudioStreamPlayer = null

@onready var day_night: CanvasModulate = $DayNight


func _ready() -> void:
	_siren = SfxLibrary.make_player(SfxLibrary.POLICE_SIREN_LOOP, SfxLibrary.BUS_POLICE)
	if _siren != null:
		_siren.volume_db = -60.0
		add_child(_siren)
	GameState.push_notification(tr("NOTIF_WELCOME"), "info")
	# Sprint 2: load the save (if any) once every node of the world is ready.
	var manager := get_node_or_null("/root/SaveManager")
	if manager != null:
		manager.call_deferred("on_world_ready")


func _process(delta: float) -> void:
	day_night.color = DAY_COLOR.lerp(NIGHT_COLOR, GameState.night_factor())
	_update_siren(delta)


func _update_siren(delta: float) -> void:
	if _siren == null:
		return
	var level := GameState.wanted_level
	var active := level >= SIREN_MIN_LEVEL
	if active and not _siren.playing:
		_siren.volume_db = -50.0
		_siren.play()
	if not _siren.playing:
		return
	var target := -60.0
	if active:
		target = SIREN_DB_LEVEL_3 if level >= 3 else SIREN_DB_LEVEL_2
	_siren.volume_db = lerpf(_siren.volume_db, target, clampf(SIREN_FADE * delta, 0.0, 1.0))
	if not active and _siren.volume_db <= -55.0:
		_siren.stop()
