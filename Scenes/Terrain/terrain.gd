class_name Terrain
extends TileMapLayer

@export var width := 15
@export var height := 15

@onready var debug_panel : Panel = $DebugPanel

func _ready() -> void:
	debug_panel.size = Vector2(width * 16, height * 16)
	@warning_ignore("integer_division")
	set_cell(Vector2i(width/2, height/2), 0, Vector2i(3, 3))

func rotate_tiles() -> void:
	var tiles = {}
	
	for x in range(0, width):
		for y in range(0, height):
			var cell : Vector2i = Vector2i(x, y)
			if get_cell_source_id(cell) != -1:
				tiles[cell] = get_cell_atlas_coords(cell)
	
	clear()
	
	for cell in tiles:
		var new_coords = Vector2i(height - 1 - cell.y, cell.x)
		set_cell(new_coords, 0, tiles[cell])
	
	var tmp = width
	width = height
	height = tmp
	
	debug_panel.size = Vector2(width * 16, height * 16)
