extends Node2D
## Cena principal do protótipo: Docas Velhas + jogador + veículos + estação de produção + ponto de venda + HUD.
## Controla a cor global do ciclo dia/noite (CanvasModulate).
## ÁUDIO: sirene sfx_police_siren_loop.tres (bus Police), baixa, com procura ≥ 2 (ainda não há carros patrulha).
## HOOK ÁUDIO: ambiente urbano dia/noite e música dinâmica por nível de procura (AudioStreamPlayer em bus "Music").

const DAY_COLOR := Color(1, 1, 1)
const NIGHT_COLOR := Color(0.42, 0.47, 0.72)
const SfxLibrary := preload("res://scripts/audio/sfx_library.gd")
const SIREN_MIN_LEVEL := 2
const SIREN_DB_LEVEL_2 := -20.0
const SIREN_DB_LEVEL_3 := -13.0
const SIREN_FADE := 1.5 # velocidade do fade (interpolação exponencial)

var _siren: AudioStreamPlayer = null

@onready var day_night: CanvasModulate = $DayNight


func _ready() -> void:
	_siren = SfxLibrary.make_player(SfxLibrary.POLICE_SIREN_LOOP, SfxLibrary.BUS_POLICE)
	if _siren != null:
		_siren.volume_db = -60.0
		add_child(_siren)
	GameState.push_notification("Bem-vindo às Docas Velhas, Vasco. Produz no Armazém 4B e vende no cais.", "info")


func _stop_all_audio(node: Node) -> void:
	if node is AudioStreamPlayer:
		(node as AudioStreamPlayer).stop()
		(node as AudioStreamPlayer).stream = null
	elif node is AudioStreamPlayer2D:
		(node as AudioStreamPlayer2D).stop()
		(node as AudioStreamPlayer2D).stream = null
	for child in node.get_children():
		_stop_all_audio(child)


func _exit_tree() -> void:
	# Evita "resources still in use" ao fechar com sons ainda a tocar.
	_stop_all_audio(self)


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
