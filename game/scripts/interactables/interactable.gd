extends Area2D
## Base for interactive objects (physics layer 4 "Interactables").
## The player detects them with its "Detector" Area2D and calls get_prompt()/interact().

## Translation key (or plain text) of the name shown in the world; use get_display_name() to read it.
@export var display_name: String = ""


## Translated display name.
func get_display_name() -> String:
	return tr(display_name)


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
