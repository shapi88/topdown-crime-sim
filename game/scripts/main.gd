extends Node2D
## Cena principal do protótipo: Docas Velhas + jogador + veículos + estação de produção + ponto de venda + HUD.
## Controla a cor global do ciclo dia/noite (CanvasModulate).
## HOOK ÁUDIO: ambiente urbano dia/noite e música dinâmica por nível de procura (AudioStreamPlayer em bus "Music").

const DAY_COLOR := Color(1, 1, 1)
const NIGHT_COLOR := Color(0.42, 0.47, 0.72)

@onready var day_night: CanvasModulate = $DayNight


func _ready() -> void:
	GameState.push_notification("Bem-vindo às Docas Velhas, Vasco. Produz no Armazém 4B e vende no cais.", "info")


func _process(_delta: float) -> void:
	day_night.color = DAY_COLOR.lerp(NIGHT_COLOR, GameState.night_factor())
