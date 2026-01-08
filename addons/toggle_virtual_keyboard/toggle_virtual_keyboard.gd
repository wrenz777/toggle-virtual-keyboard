@tool
extends EditorPlugin

var custom_buttons_bar : Control

func _enter_tree() -> void:
	custom_buttons_bar = HBoxContainer.new()
	custom_buttons_bar.set_anchors_preset(Control.PRESET_HCENTER_WIDE)
	add_control_to_container(EditorPlugin.CONTAINER_TOOLBAR, custom_buttons_bar)
	
func _exit_tree() -> void:
	virtual_kbd_button.button_pressed = true
	
	remove_control_from_container(EditorPlugin.CONTAINER_TOOLBAR, custom_buttons_bar)
	custom_buttons_bar.free()

var virtual_kbd_button :Button

func get_script_code_edit() -> CodeEdit:
	if EditorInterface.get_script_editor().get_current_editor():
		return EditorInterface.get_script_editor().get_current_editor().get_base_editor()
	else:
		return null
	
func _ready() -> void:
	
	virtual_kbd_button = Button.new()
	virtual_kbd_button.toggle_mode = true
	virtual_kbd_button.icon_alignment = HORIZONTAL_ALIGNMENT_CENTER
	virtual_kbd_button.icon = EditorInterface.get_editor_theme().get_icon(&"Keyboard", &"EditorIcons")
	virtual_kbd_button.theme_type_variation = &"FlatButton"
	virtual_kbd_button.focus_mode = Control.FOCUS_ACCESSIBILITY
	virtual_kbd_button.toggled.connect(_on_virtual_kbd_button_toggled)
	custom_buttons_bar.add_child(virtual_kbd_button)
	
	virtual_kbd_button.button_pressed = true

func _on_virtual_kbd_button_toggled(toggled :bool) -> void:
	if get_script_code_edit():
		get_script_code_edit().virtual_keyboard_enabled = toggled
	
	if !toggled:
		DisplayServer.virtual_keyboard_hide()
