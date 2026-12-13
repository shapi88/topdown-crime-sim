extends Area2D
## Base para objetos interativos (camada física 4 "Interactables").
## O jogador deteta-os com o seu Area2D "Detector" e chama get_prompt()/interact().

@export var display_name: String = ""


func _setup_interactable() -> void:
	collision_layer = 8 # Interactables
	collision_mask = 0
	monitoring = false
	monitorable = true


func get_prompt(_player: Node) -> String:
	return ""


func interact(_player: Node) -> void:
	pass


func _make_world_label(text: String, y_offset: float, color: Color) -> Label:
	var label := Label.new()
	label.text = text
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.add_theme_font_size_override("font_size", 13)
	label.add_theme_color_override("font_color", color)
	label.add_theme_color_override("font_outline_color", Color(0, 0, 0, 0.9))
	label.add_theme_constant_override("outline_size", 4)
	label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	label.size = Vector2(240, 20)
	label.position = Vector2(-120, y_offset)
	add_child(label)
	return label
