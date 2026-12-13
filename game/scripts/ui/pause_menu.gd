extends CanvasLayer
## Menu de pausa (Esc / Start) com a lista de controlos e opções de guardar/carregar.

const CONTROLS: Array = [
	["Ação", "Teclado", "Comando"],
	["Mover / virar", "WASD / Setas", "Analógico esq. / D-pad"],
	["Acelerar", "W / Seta cima", "RT / A"],
	["Travar / marcha-atrás", "S / Seta baixo", "LT / B"],
	["Travão de mão (drift)", "Espaço", "RB"],
	["Interagir", "E", "X"],
	["Entrar / sair do carro", "F", "Y"],
	["Repor carro", "R", "Select"],
	["Guardar / carregar", "F5 / F9", "—"],
	["Pausa", "Esc", "Start"],
]

var _resume_button: Button


func _ready() -> void:
	layer = 20
	process_mode = Node.PROCESS_MODE_ALWAYS
	visible = false
	var dim := ColorRect.new()
	dim.color = Color(0, 0, 0, 0.65)
	dim.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(dim)
	var center := CenterContainer.new()
	center.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(center)
	var panel := PanelContainer.new()
	var style := StyleBoxFlat.new()
	style.bg_color = Color(0.08, 0.09, 0.11, 0.95)
	style.set_corner_radius_all(10)
	style.set_content_margin_all(24)
	panel.add_theme_stylebox_override("panel", style)
	center.add_child(panel)
	var box := VBoxContainer.new()
	box.add_theme_constant_override("separation", 12)
	panel.add_child(box)
	var title := Label.new()
	title.text = "PAUSA"
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.add_theme_font_size_override("font_size", 34)
	title.add_theme_color_override("font_color", Color(1, 0.85, 0.4))
	box.add_child(title)
	var grid := GridContainer.new()
	grid.columns = 3
	grid.add_theme_constant_override("h_separation", 28)
	grid.add_theme_constant_override("v_separation", 4)
	box.add_child(grid)
	var first := true
	for row: Array in CONTROLS:
		for cell in row:
			var label := Label.new()
			label.text = str(cell)
			label.add_theme_font_size_override("font_size", 15)
			if first:
				label.add_theme_color_override("font_color", Color(0.7, 0.75, 0.85))
			grid.add_child(label)
		first = false
	_resume_button = _add_button(box, "Continuar", _on_resume)
	_add_button(box, "Guardar jogo", _on_save)
	_add_button(box, "Carregar jogo", _on_load)
	_add_button(box, "Sair do jogo", _on_quit)


func _add_button(parent: Control, text: String, callback: Callable) -> Button:
	var button := Button.new()
	button.text = text
	button.custom_minimum_size = Vector2(260, 36)
	button.pressed.connect(callback)
	parent.add_child(button)
	return button


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("pause"):
		set_paused(not get_tree().paused)
		get_viewport().set_input_as_handled()


func set_paused(paused: bool) -> void:
	get_tree().paused = paused
	visible = paused
	if paused:
		_resume_button.grab_focus()


func _on_resume() -> void:
	set_paused(false)


func _on_save() -> void:
	GameState.save_game()


func _on_load() -> void:
	GameState.load_game()
	set_paused(false)


func _on_quit() -> void:
	get_tree().paused = false
	GameState.request_quit()
