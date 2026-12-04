extends Node2D

const Route := preload("res://scenes/carrot_route.tscn")
const Saves := preload("res://game/world_saves.gd")
const COTTAGE := preload("res://assets/characters/perkin/room.png")

var saves := Saves.new()
var world: Node2D
var overlay: CanvasLayer
var screen: Control
var panel: VBoxContainer
var message: Label
var focus_target: Control


func _ready() -> void:
	overlay = CanvasLayer.new()
	overlay.layer = 5
	add_child(overlay)
	show_title()


func _unhandled_input(event: InputEvent) -> void:
	if world and event.is_action_pressed("ui_cancel") and not event.is_echo():
		get_viewport().set_input_as_handled()
		if screen.visible:
			_resume()
		else:
			show_pause()


func show_title() -> void:
	_build_screen("GuineaPig Land", "Stellax Games", true)
	focus_target = _button("New world", show_create, true)
	_button("Load world", show_load)
	if FileAccess.file_exists(Saves.LEGACY_PATH) and not FileAccess.file_exists(
			saves.directory.path_join("imported-carrot-route.cfg")):
		_button("Import earlier carrot route", _import_legacy)
	_button("Quit", get_tree().quit.bind(0))
	_show_screen()


func show_create() -> void:
	_build_screen("New world", "Choose a name for your world.", true)
	var field := LineEdit.new()
	field.custom_minimum_size.y = 46
	field.placeholder_text = "World name"
	field.max_length = 32
	panel.add_child(field)
	panel.move_child(field, message.get_index())
	field.text_submitted.connect(_create_world)
	_button("Create world", func(): _create_world(field.text), true)
	_button("Back", show_title)
	focus_target = field
	_show_screen()


func show_load() -> void:
	_build_screen("Load world", "Choose a world to return to.", true)
	var list := saves.list_worlds()
	var back := _button("Back", show_title)
	focus_target = back
	if list.is_empty():
		_feedback("Create a world to start playing.")
	else:
		var scroll := ScrollContainer.new()
		scroll.custom_minimum_size.y = minf(list.size() * 54.0, 270.0)
		scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
		scroll.follow_focus = true
		panel.add_child(scroll)
		panel.move_child(scroll, back.get_index())
		var rows := VBoxContainer.new()
		rows.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		scroll.add_child(rows)
		for entry in list:
			var detail := "Carrot request complete" if entry.fed else "Carrot request available"
			var button := _button("%s  ·  %s" % [entry.name, detail if entry.readable else "Save unavailable"],
				_open_world.bind(entry.path, entry.name), false, rows)
			button.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
			button.disabled = not entry.readable
			button.tooltip_text = "Saved " + Time.get_datetime_string_from_unix_time(entry.modified, true) + " UTC"
			if entry.readable and focus_target == back:
				focus_target = button
	_show_screen()


func show_pause() -> void:
	world.process_mode = Node.PROCESS_MODE_DISABLED
	world.stop_movement()
	_build_screen("Paused", world.world_name, false)
	focus_target = _button("Resume", _resume, true)
	_button("Save world", _save_world)
	_button("Save and return to menu", _save_and_return)
	_show_screen()


func _create_world(raw_name: String) -> void:
	var result := saves.create_world(raw_name)
	if result.error == ERR_INVALID_PARAMETER:
		_feedback("Enter a name for your world.")
	elif result.error != OK:
		_feedback("The world could not be saved. Try again.")
	else:
		_open_world(result.path, result.name)


func _import_legacy() -> void:
	var data := ConfigFile.new()
	if data.load(Saves.LEGACY_PATH) != OK:
		_feedback("The earlier save could not be read.")
		return
	var result := saves.create_world("My first world", data)
	if result.error == OK:
		_open_world(result.path, result.name)
	else:
		_feedback("The earlier save could not be imported.")


func _open_world(path: String, title: String) -> void:
	var data := ConfigFile.new()
	if data.load(path) != OK or data.get_value("world", "version", 0) != Saves.FORMAT:
		_feedback("The world could not be loaded.")
		return
	world = Route.instantiate()
	world.save_path = path
	world.world_name = title
	add_child(world)
	world.menu_requested.connect(show_pause)
	_resume()


func _resume() -> void:
	screen.hide()
	world.process_mode = Node.PROCESS_MODE_INHERIT


func _save_world() -> bool:
	var success: bool = world.save_world()
	_feedback("World saved." if success else "Could not save the world. Try again.")
	return success


func _feedback(text: String) -> void:
	message.text = text
	message.show()


func _save_and_return() -> void:
	if _save_world():
		world.queue_free()
		world = null
		show_title()


func _build_screen(title: String, subtitle: String, painted: bool) -> void:
	if is_instance_valid(screen):
		screen.hide()
		screen.queue_free()
	screen = Control.new()
	overlay.add_child(screen)
	screen.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	if painted:
		var background := TextureRect.new()
		background.texture = COTTAGE
		background.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		background.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
		screen.add_child(background)
		background.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	var veil := ColorRect.new()
	veil.color = Color("#21171370")
	screen.add_child(veil)
	veil.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	var center := CenterContainer.new()
	screen.add_child(center)
	center.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	var frame := PanelContainer.new()
	frame.custom_minimum_size.x = 490
	frame.add_theme_stylebox_override("panel", _style("#2d241dee", "#c5a46e", 28))
	center.add_child(frame)
	panel = VBoxContainer.new()
	panel.add_theme_constant_override("separation", 10)
	frame.add_child(panel)
	var heading := Label.new()
	heading.text = title
	heading.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	heading.add_theme_font_size_override("font_size", 40)
	heading.add_theme_color_override("font_color", Color("#fce0a4"))
	panel.add_child(heading)
	var description := Label.new()
	description.text = subtitle
	description.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	description.add_theme_color_override("font_color", Color("#dfccaf"))
	panel.add_child(description)
	message = Label.new()
	message.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	message.add_theme_color_override("font_color", Color("#ffd78a"))
	message.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	message.hide()
	panel.add_child(message)


func _button(title: String, action: Callable, primary := false, parent: Control = null) -> Button:
	var button := Button.new()
	button.text = title
	button.custom_minimum_size.y = 44
	button.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	button.add_theme_font_size_override("font_size", 18)
	button.add_theme_stylebox_override("normal", _style("#4a6441" if primary else "#554032", "#8a7155", 9))
	button.add_theme_stylebox_override("hover", _style("#627b54" if primary else "#71543c", "#e1b877", 9))
	button.add_theme_stylebox_override("pressed", _style("#37482f" if primary else "#493628", "#e1b877", 9))
	var focus := _style("#ffffff00", "#ffe1a3", 9)
	focus.set_border_width_all(2)
	button.add_theme_stylebox_override("focus", focus)
	button.pressed.connect(action)
	if parent == null:
		parent = panel
	parent.add_child(button)
	if parent == panel:
		panel.move_child(button, message.get_index())
	return button


func _style(fill: String, border: String, padding: int) -> StyleBoxFlat:
	var style := StyleBoxFlat.new()
	style.bg_color = Color(fill)
	style.border_color = Color(border)
	style.set_border_width_all(1)
	style.set_corner_radius_all(10)
	for side in [SIDE_LEFT, SIDE_TOP, SIDE_RIGHT, SIDE_BOTTOM]:
		style.set_content_margin(side, padding)
	return style


func _show_screen() -> void:
	focus_target.grab_focus()
