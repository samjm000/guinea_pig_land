extends Node2D

signal menu_requested

const Perkin := preload("res://game/perkin.gd")
const Saves := preload("res://game/world_saves.gd")
const COTTAGE := preload("res://assets/characters/perkin/room.png")
const PIG_ATLAS := preload("res://assets/guinea_pigs/fur-atlas-painted.png")
const SAVE_PATH := "user://carrot-route.cfg"
const WALK_AREA := Rect2(90, 475, 1100, 195)
const PIG := Vector2(510, 560)
const DOOR := Vector2(1080, 610)
const PATCH := Vector2(330, 530)
const RANGE := 75.0
const SPEED := 240.0
const REWARD_UNITS := 1

@onready var player: Node2D = $Perkin
@onready var status: Label = $HUD/Margin/Stack/Status
@onready var instructions: Label = $HUD/Margin/Stack/Instructions
@onready var hint: Label = $HUD/Margin/Stack/Hint

var pig_texture: ImageTexture
var garden := false
var has_carrot := false
var fed := false
var save_readable := true
var destination := Vector2.ZERO
var interact_on_arrival := false
var save_path := SAVE_PATH
var world_name := ""


func _ready() -> void:
	pig_texture = Perkin.crop_cell(PIG_ATLAS.get_image(), 3, 3, 0, 100)
	var saved := ConfigFile.new()
	var error := saved.load(save_path)
	if error == OK:
		fed = saved.get_value("care", "fed", false) == true
		has_carrot = not fed and saved.get_value("care", "carrot", false) == true
	elif error != ERR_FILE_NOT_FOUND:
		save_readable = false
		hint.text = "The care save could not be read. Progress is paused."
	_enter_room(has_carrot)
	if error == OK and saved.has_section("position"):
		_enter_room(saved.get_value("position", "garden", false) == true)
		var point: Variant = saved.get_value("position", "perkin", player.position)
		if point is Vector2 and point.is_finite():
			player.position = _on_floor(point)
	$HUD/Menu.visible = not world_name.is_empty()
	$HUD/Menu.pressed.connect(func(): menu_requested.emit())
	_update_hud()


func _physics_process(delta: float) -> void:
	var direction := Input.get_vector("move_left", "move_right", "move_up", "move_down")
	var previous := player.position
	if not direction.is_zero_approx():
		player.position += direction * SPEED * delta
		stop_movement()
	elif destination != Vector2.ZERO:
		player.position = player.position.move_toward(destination, SPEED * delta)
		if player.position.is_equal_approx(destination):
			var should_interact := interact_on_arrival
			stop_movement()
			if should_interact:
				_interact()
				previous = player.position
	player.position = _on_floor(player.position)
	player.animate((player.position - previous).normalized(), delta)
	_update_instruction()
	queue_redraw()


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("interact") and not event.is_echo():
		stop_movement()
		_interact()
	elif event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		_walk_to(get_global_mouse_position())


func _walk_to(point: Vector2) -> void:
	interact_on_arrival = false
	for target: Vector2 in [DOOR, PATCH if garden else PIG]:
		if Rect2(target - Vector2(68, 62), Vector2(136, 102)).has_point(point):
			destination = target
			interact_on_arrival = true
			return
	destination = _on_floor(point)


func stop_movement() -> void:
	destination = Vector2.ZERO
	interact_on_arrival = false


func _on_floor(point: Vector2) -> Vector2:
	return point.clamp(WALK_AREA.position, WALK_AREA.end)


func _interact() -> void:
	if player.position.distance_to(DOOR) <= RANGE:
		_enter_room(not garden)
	elif garden and player.position.distance_to(PATCH) <= RANGE and not has_carrot and not fed:
		if _save_care(true, false):
			hint.text = "Carrot picked. Head back to the guinea pig room."
	elif not garden and player.position.distance_to(PIG) <= RANGE:
		if has_carrot and _save_care(false, true):
			hint.text = "Carrot delivered. You earned half a guinea coin!"
		elif not has_carrot:
			hint.text = "Your guinea pig is happy." if fed else "Could I have a carrot, please?"
	_update_hud()


func _save_care(next_carrot: bool, next_fed: bool) -> bool:
	if not save_readable:
		hint.text = "The care save could not be read. Progress is paused."
		return false
	if not _write_snapshot(next_carrot, next_fed):
		hint.text = "Could not save your care progress. Try again."
		return false
	has_carrot = next_carrot
	fed = next_fed
	return true


func save_world() -> bool:
	return save_readable and _write_snapshot(has_carrot, fed)


func _write_snapshot(next_carrot: bool, next_fed: bool) -> bool:
	var saved := ConfigFile.new()
	if not world_name.is_empty():
		saved.set_value("world", "version", Saves.FORMAT)
		saved.set_value("world", "name", world_name)
		saved.set_value("position", "garden", garden)
		saved.set_value("position", "perkin", player.position)
	saved.set_value("care", "carrot", next_carrot)
	saved.set_value("care", "fed", next_fed)
	return Saves.write(save_path, saved) == OK


func _enter_room(outside: bool) -> void:
	garden = outside
	player.position = DOOR - Vector2(110, 0)
	stop_movement()
	queue_redraw()


func _update_hud() -> void:
	var room := "Garden (layout preview)" if garden else "Guinea pig room"
	var coin_units := REWARD_UNITS if fed else 0
	status.text = "%s   ·   Guinea coins  %s   ·   Carrots  %d" % [
		room, str(coin_units / 2.0), int(has_carrot)]
	$HUD/Margin/Stack/Happiness.value = 100 if fed else 60
	hint.visible = not hint.text.is_empty()
	_update_instruction()


func _update_instruction() -> void:
	if player.position.distance_to(DOOR) <= RANGE:
		instructions.text = "E  ·  Return to the guinea pig room" if garden else "E  ·  Go to the garden"
	elif garden and player.position.distance_to(PATCH) <= RANGE and not fed and not has_carrot:
		instructions.text = "E  ·  Pick a carrot"
	elif not garden and player.position.distance_to(PIG) <= RANGE:
		instructions.text = "E  ·  Give carrot" if has_carrot else "E  ·  Check on your guinea pig"
	elif fed:
		instructions.text = "Carrot request complete"
	elif has_carrot:
		instructions.text = "Take the carrot to your guinea pig"
	else:
		instructions.text = "Your guinea pig would like a carrot from the garden"


func _draw() -> void:
	if garden:
		draw_rect(Rect2(0, 0, 1280, 720), Color("#42624d"))
		draw_rect(WALK_AREA.grow(22), Color("#6e8c61"))
		draw_rect(Rect2(PATCH - Vector2(130, 115), Vector2(260, 98)), Color("#664b39"))
		_draw_marker(PATCH, "Vegetable patch")
	else:
		draw_texture_rect(COTTAGE, Rect2(0, 0, 1280, 720), false)
		if pig_texture:
			var size := Vector2(pig_texture.get_size()) * (106.0 / pig_texture.get_width())
			draw_texture_rect(pig_texture, Rect2(PIG - Vector2(size.x * 0.5, size.y), size), false)
		_draw_marker(PIG, "Guinea pig")
	_draw_marker(DOOR, "Home" if garden else "Garden")
	if destination != Vector2.ZERO:
		draw_set_transform(destination, 0.0, Vector2(1.0, 0.44))
		draw_arc(Vector2.ZERO, 13, 0.0, TAU, 32, Color("#ffe0a3"), 2.5, true)


func _draw_marker(point: Vector2, title: String) -> void:
	var font := ThemeDB.fallback_font
	var width := font.get_string_size(title, HORIZONTAL_ALIGNMENT_LEFT, -1, 18).x
	var left := point.x - width * 0.5
	var nearby := player.position.distance_to(point) <= RANGE
	var marker := Rect2(left - 10, point.y + 8, width + 20, 28)
	draw_rect(marker, Color("#634821") if nearby else Color("#2f241dee"))
	if nearby:
		draw_rect(marker, Color("#f0c878"), false, 1.5)
	draw_string(font, Vector2(left, point.y + 28), title, HORIZONTAL_ALIGNMENT_LEFT, -1, 18, Color("#fff0d1"))
