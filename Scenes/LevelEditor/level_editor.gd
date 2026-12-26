extends Node2D

@onready var buttons_vbox : VBoxContainer = $GUI/HBoxContainer/Buttons
@onready var cursor_sprite : AnimatedSprite2D = $CursorSprite
@onready var level_border : LevelBorder = $LevelBorder

@onready var level_tiles : LevelTiles = $LevelTiles

const MAX_LEVEL_SIZE : int = 63
const MIN_LEVEL_SIZE : int = 15

var level_size : int = 15

var selected_tile_src_id : int = -1
var selected_tile_atlass_coords : Vector2i = Vector2i.ZERO

func _ready() -> void:
	update_level_size()
	level_tiles.tile_clicked.connect(tile_clicked)

func _process(_delta: float) -> void:
	cursor_sprite.position = get_global_mouse_position()

func _input(event: InputEvent) -> void:
	if event is InputEventKey and event.is_pressed() and not event.is_echo():
		var key : InputEventKey = event as InputEventKey
		if key.keycode == KEY_Q:
			buttons_vbox.visible = !buttons_vbox.visible
		elif key.keycode == KEY_B:
			level_border.grid_enabled = !level_border.grid_enabled
			level_border.queue_redraw()

func _on_extras_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		var mouse_event : InputEventMouseButton = event as InputEventMouseButton
		if mouse_event.is_pressed() and mouse_event.button_index == 1:
			var sprite_pos : Vector2i = Vector2i(int(mouse_event.position.x / 16), int(mouse_event.position.y / 16))
			
			selected_tile_src_id = 1
			selected_tile_atlass_coords = sprite_pos
			
			cursor_sprite.play("extras")
			cursor_sprite.set_frame(sprite_pos.y * 7 + sprite_pos.x)

func _on_level_size_up_pressed() -> void:
	if level_size < MAX_LEVEL_SIZE:
		
		@warning_ignore("integer_division")
		level_tiles.set_cell(Vector2i(level_size/2, level_size/2), -1, Vector2i(-1, -1))
		
		level_size += 2
		update_level_size()

func _on_level_size_down_pressed() -> void:
	if level_size > MIN_LEVEL_SIZE:
		
		@warning_ignore("integer_division")
		level_tiles.set_cell(Vector2i(level_size/2, level_size/2), -1, Vector2i(-1, -1))
		
		for y in range(level_size):
			level_tiles.set_cell(Vector2i(level_size-1, y), -1, Vector2i(-1, -1))
			level_tiles.set_cell(Vector2i(level_size-2, y), -1, Vector2i(-1, -1))
		
		for x in range(level_size):
			level_tiles.set_cell(Vector2i(x, level_size-1), -1, Vector2i(-1, -1))
			level_tiles.set_cell(Vector2i(x, level_size-2), -1, Vector2i(-1, -1))
		
		level_size -= 2
		update_level_size()

func update_level_size():
	level_border.size = Vector2(level_size * 16, level_size * 16)
	
	@warning_ignore("integer_division")
	level_tiles.set_cell(Vector2i(level_size/2, level_size/2), 0, Vector2i(1, 0))

func _on_ground_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		var mouse_event : InputEventMouseButton = event as InputEventMouseButton
		if mouse_event.is_pressed() and mouse_event.button_index == 1:
			selected_tile_atlass_coords = Vector2i.ZERO
			selected_tile_src_id = 0
			cursor_sprite.play("ground")

func tile_clicked(tile_pos : Vector2i, left_click : bool):
	if tile_pos.x < 0 or tile_pos.x >= level_size:
		return
	
	if tile_pos.y < 0 or tile_pos.y >= level_size:
		return
	
	if left_click:
		level_tiles.set_cell(tile_pos, selected_tile_src_id, selected_tile_atlass_coords)
	else:
		level_tiles.set_cell(tile_pos, -1, Vector2i(-1, -1))
