class_name EditorLevelTiles
extends LevelTiles

@onready var border : LevelBorder = $LevelBorder

signal tile_hovered(tile_pos : Vector2i)
signal tile_clicked(tile_pos : Vector2i, left_click : bool)

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		tile_hovered.emit(
			Vector2i(level_tiles.local_to_map(get_local_mouse_position())), 
		)
	
	if event is InputEventMouseButton:
		var mouse_event : InputEventMouseButton = event as InputEventMouseButton
		tile_clicked.emit(
			Vector2i(level_tiles.local_to_map(get_local_mouse_position())),
			mouse_event.button_index == MOUSE_BUTTON_LEFT
		)

func toggle_grid():
	border.toggle_grid()

func _ready() -> void:
	@warning_ignore("integer_division")
	level_tiles.set_cell(Vector2i(width/2, height/2), 0, Vector2i(1, 0))
	
	border.size = Vector2(width * 16, height * 16)

func size_up():
	@warning_ignore("integer_division")
	level_tiles.set_cell(Vector2i(width/2, height/2), -1, Vector2i(-1, -1))
	
	width += 2
	height += 2
	
	@warning_ignore("integer_division")
	level_tiles.set_cell(Vector2i(width/2, height/2), 0, Vector2i(1, 0))
	
	border.size = Vector2(width * 16, height * 16)

func size_down():
	@warning_ignore("integer_division")
	level_tiles.set_cell(Vector2i(width/2, height/2), -1, Vector2i(-1, -1))
	
	for y in range(height):
		level_tiles.set_cell(Vector2i(width-1, y), -1, Vector2i(-1, -1))
		level_tiles.set_cell(Vector2i(width-2, y), -1, Vector2i(-1, -1))
		
	for x in range(width):
		level_tiles.set_cell(Vector2i(x, height-1), -1, Vector2i(-1, -1))
		level_tiles.set_cell(Vector2i(x, height-2), -1, Vector2i(-1, -1))
	
	width -= 2
	height -= 2
	
	@warning_ignore("integer_division")
	level_tiles.set_cell(Vector2i(width/2, height/2), 0, Vector2i(1, 0))
	
	border.size = Vector2(width * 16, height * 16)
