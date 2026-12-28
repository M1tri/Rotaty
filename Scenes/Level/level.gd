extends Node2D

@export var level_data_path : String = ""

var width : int = -1
var height : int = -1

@onready var level_terrain : TileMapLayer = $LevelTerrain
@onready var player : Player = $Player

func _ready() -> void:
	var json : String = FileAccess.open(level_data_path, FileAccess.READ).get_as_text()
	var level_data : Dictionary = JSON.parse_string(json)
	
	width = level_data[Global.LEVEL_DATA_WIDTH]
	height = level_data[Global.LEVEL_DATA_HEIGHT]
	
	var tiles : Array = level_data[Global.LEVEL_DATA_TILES]
	for tile in tiles:
		var pos : Vector2i = Vector2i(
			tile[Global.LEVEL_TILE_DATA_POSITION][0],
			tile[Global.LEVEL_TILE_DATA_POSITION][1]
		)
		
		var atlas_id : int = tile[Global.LEVEL_TILE_DATA_ATLAS_ID]
		var atlas_coords : Vector2i = Vector2i(
			tile[Global.LEVEL_TILE_DATA_ATLAS_COORDS][0],
			tile[Global.LEVEL_TILE_DATA_ATLAS_COORDS][1]
		)
		
		level_terrain.set_cell(pos, atlas_id, atlas_coords)
	player.rotate_level.connect(rotate_tiles)

func rotate_tiles() -> void:
	var tiles = {}
	
	for x in range(0, width):
		for y in range(0, height):
			var cell : Vector2i = Vector2i(x, y)
			if level_terrain.get_cell_source_id(cell) != -1:
				var cell_data = level_terrain.get_cell_tile_data(cell)
				var rotation_invariant : bool = cell_data.get_custom_data("Invariant") as bool
				
				var new_atlas_coords : Vector2i = level_terrain.get_cell_atlas_coords(cell)
				
				if not rotation_invariant:
					new_atlas_coords.y = (new_atlas_coords.y + 1) % 4
				
				tiles[cell] = [level_terrain.get_cell_source_id(cell), new_atlas_coords]
	
	level_terrain.clear()
	
	for cell in tiles:
		var new_coords = Vector2i(cell.y, width - 1 - cell.x)
		level_terrain.set_cell(new_coords, tiles[cell][0], tiles[cell][1])
	
	var tmp = width
	width = height
	height = tmp
