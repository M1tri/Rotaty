class_name LevelTiles
extends TileMapLayer

var width := 15
var height := 15

@onready var border : LevelBorder = $LevelBorder

signal tile_hovered(tile_pos : Vector2i)
signal tile_clicked(tile_pos : Vector2i, left_click : bool)

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		tile_hovered.emit(
			Vector2i(local_to_map(get_local_mouse_position())), 
		)
	
	if event is InputEventMouseButton:
		var mouse_event : InputEventMouseButton = event as InputEventMouseButton
		tile_clicked.emit(
			Vector2i(local_to_map(get_local_mouse_position())),
			mouse_event.button_index == MOUSE_BUTTON_LEFT
		)

func toggle_grid():
	border.toggle_grid()

func _ready() -> void:
	@warning_ignore("integer_division")
	set_cell(Vector2i(width/2, height/2), 0, Vector2i(1, 0))
	
	border.size = Vector2(width * 16, height * 16)

func rotate_tiles() -> void:
	var tiles = {}
	
	for x in range(0, width):
		for y in range(0, height):
			var cell : Vector2i = Vector2i(x, y)
			if get_cell_source_id(cell) != -1:
				var cell_data = get_cell_tile_data(cell)
				var rotation_invariant : bool = cell_data.get_custom_data("Invariant") as bool
				
				var new_atlas_coords : Vector2i = get_cell_atlas_coords(cell)
				
				if not rotation_invariant:
					new_atlas_coords.y = (new_atlas_coords.y + 1) % 4
				
				tiles[cell] = [get_cell_source_id(cell), new_atlas_coords]
	
	clear()
	
	for cell in tiles:
		var new_coords = Vector2i(cell.y, width - 1 - cell.x)
		set_cell(new_coords, tiles[cell][0], tiles[cell][1])
	
	var tmp = width
	width = height
	height = tmp

func size_up():
	@warning_ignore("integer_division")
	set_cell(Vector2i(width/2, height/2), -1, Vector2i(-1, -1))
	
	width += 2
	height += 2
	
	@warning_ignore("integer_division")
	set_cell(Vector2i(width/2, height/2), 0, Vector2i(1, 0))
	
	border.size = Vector2(width * 16, height * 16)

func size_down():
	@warning_ignore("integer_division")
	set_cell(Vector2i(width/2, height/2), -1, Vector2i(-1, -1))
	
	for y in range(height):
		set_cell(Vector2i(width-1, y), -1, Vector2i(-1, -1))
		set_cell(Vector2i(width-2, y), -1, Vector2i(-1, -1))
		
	for x in range(width):
		set_cell(Vector2i(x, height-1), -1, Vector2i(-1, -1))
		set_cell(Vector2i(x, height-2), -1, Vector2i(-1, -1))
	
	width -= 2
	height -= 2
	
	@warning_ignore("integer_division")
	set_cell(Vector2i(width/2, height/2), 0, Vector2i(1, 0))
	
	border.size = Vector2(width * 16, height * 16)

func get_tile_data() -> Array:
	var tile_data : Array = []
	for x in range(height):
		for y in range(width):
			var cell : Vector2i = Vector2i(x, y)
			if get_cell_source_id(cell) != -1:
				tile_data.append({
					"position" : [cell.x, cell.y],
					"atlas_id" : get_cell_source_id(cell),
					"atlas_coords" : get_cell_atlas_coords(cell)
					})
	
	return tile_data
