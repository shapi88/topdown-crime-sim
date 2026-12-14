extends CanvasLayer
## Pause menu (Esc / Start) with the controls list and save/load options. Text goes through tr().
## Styled by the project theme (steel 9-slice panel, 3-state buttons, bitmap fonts) via UiSkin; buttons play
## ui_focus / ui_click and show a yellow ">" cursor when focused (keyboard / gamepad).

const UiSkin := preload("res://scripts/art/ui_skin.gd")
const SfxLibrary := preload("res://scripts/audio/sfx_library.gd")
const Minimap := preload("res://scripts/ui/minimap.gd")

const CONTROLS: Array = [
	# Every cell goes through tr(); plain key names ("E", "RB") have no translation and pass through unchanged.
	["CTRL_HEADER_ACTION", "CTRL_HEADER_KEYBOARD", "CTRL_HEADER_GAMEPAD"],
	["CTRL_ACTION_MOVE", "CTRL_KEYS_MOVE", "CTRL_PAD_MOVE"],
	["CTRL_ACTION_ACCELERATE", "CTRL_KEYS_ACCELERATE", "RT / A"],
	["CTRL_ACTION_BRAKE", "CTRL_KEYS_BRAKE", "LT / B"],
	["CTRL_ACTION_HANDBRAKE", "KEY_SPACE", "RB"],
	["CTRL_ACTION_INTERACT", "E", "X"],
	["CTRL_ACTION_ENTER_EXIT", "F", "Y"],
	["CTRL_ACTION_RESET_VEHICLE", "R", "Select"],
	["CTRL_ACTION_SAVE_LOAD", "F5 / F9", "—"],
	["CTRL_ACTION_FIRE", "CTRL_KEYS_FIRE", "RT"],
	["CTRL_ACTION_SWITCH_WEAPON", "CTRL_KEYS_SWITCH_WEAPON", "LB / RB"],
	["CTRL_ACTION_RELOAD", "R", "B"],
	["CTRL_ACTION_PAUSE", "Esc", "Start"],
]

var _resume_button: Button
var _new_game_button: Button
var _confirm: ConfirmationDialog
var _minimap_button: Button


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
	UiSkin.ensure_applied()
	var panel := PanelContainer.new() # steel 9-slice panel from the project theme
	center.add_child(panel)
	var box := VBoxContainer.new()
	box.add_theme_constant_override("separation", 3)
	panel.add_child(box)
	var title := Label.new()
	title.text = tr("PAUSE_TITLE")
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.theme_type_variation = "HUDTitle"
	title.add_theme_font_override("font", UiSkin.text_font())
	box.add_child(title)
	var grid := GridContainer.new()
	grid.columns = 3
	grid.add_theme_constant_override("h_separation", 10)
	grid.add_theme_constant_override("v_separation", 0)
	box.add_child(grid)
	var first := true
	for row: Array in CONTROLS:
		for cell in row:
			var label := Label.new()
			label.text = tr(str(cell))
			if first:
				label.theme_type_variation = "HUDTitle"
			grid.add_child(label)
		first = false
	_resume_button = _add_button(box, tr("MENU_RESUME"), _on_resume)
	_minimap_button = _add_button(box, "", _on_minimap_toggle)
	_update_minimap_button()
	_add_button(box, tr("MENU_SAVE"), _on_save)
	_add_button(box, tr("MENU_LOAD"), _on_load)
	_new_game_button = _add_button(box, tr("MENU_NEW_GAME"), _on_new_game)
	_add_button(box, tr("MENU_QUIT"), _on_quit)


	_build_confirm()


func _build_confirm() -> void:
	_confirm = ConfirmationDialog.new()
	_confirm.title = tr("NEW_GAME_CONFIRM_TITLE")
	_confirm.dialog_text = tr("NEW_GAME_CONFIRM_TEXT")
	_confirm.ok_button_text = tr("NEW_GAME_CONFIRM_OK")
	_confirm.cancel_button_text = tr("MENU_CANCEL")
	_confirm.process_mode = Node.PROCESS_MODE_ALWAYS
	_confirm.confirmed.connect(_on_new_game_confirmed)
	_confirm.canceled.connect(func() -> void: _new_game_button.grab_focus())
	add_child(_confirm)


func _add_button(parent: Control, text: String, callback: Callable) -> Button:
	var button := Button.new()
	button.text = text
	button.custom_minimum_size = Vector2(150, 16)
	button.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	button.pressed.connect(callback)
	UiSkin.wire_button(button)
	parent.add_child(button)
	return button


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("pause"):
		set_paused(not get_tree().paused)
		get_viewport().set_input_as_handled()


func set_paused(paused: bool) -> void:
	if paused != visible:
		SfxLibrary.play_ui(self, SfxLibrary.UI_CLICK if paused else SfxLibrary.UI_BACK, -4.0)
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


func _on_new_game() -> void:
	_confirm.popup_centered()
	_confirm.get_cancel_button().grab_focus() # safe default for gamepad users


func _on_new_game_confirmed() -> void:
	var manager := get_node_or_null("/root/SaveManager")
	if manager != null:
		manager.call("new_game")


func _on_quit() -> void:
	get_tree().paused = false
	GameState.request_quit()


func _on_minimap_toggle() -> void:
	Minimap.set_rotation_enabled(not Minimap.rotate_with_player)
	_update_minimap_button()


func _update_minimap_button() -> void:
	Minimap.load_settings()
	var mode := tr("MENU_MINIMAP_ROTATE") if Minimap.rotate_with_player else tr("MENU_MINIMAP_NORTH_UP")
	_minimap_button.set_meta("base_text", tr("MENU_MINIMAP") % mode)
	_minimap_button.text = ("> " if _minimap_button.has_focus() else "") + str(_minimap_button.get_meta("base_text"))
