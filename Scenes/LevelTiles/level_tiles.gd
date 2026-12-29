class_name LevelTiles
extends Node2D

@onready var level_tiles : TileMapLayer = $LevelTileLayer

var width := 15
var height := 15

func place_cell(pos : Vector2i, atlas_id : int, atlas_coords : Vector2i):
	level_tiles.set_cell(pos, atlas_id, atlas_coords)

func delete_cell(pos : Vector2i):
	level_tiles.set_cell(pos, -1, Vector2i(-1, -1))

func rotate_tiles(clockwise : bool = false) -> void:
	var tiles = {}
	
	for x in range(0, width):
		for y in range(0, height):
			var cell : Vector2i = Vector2i(x, y)
			if level_tiles.get_cell_source_id(cell) != -1:
				var cell_data = level_tiles.get_cell_tile_data(cell)
				var rotation_invariant : bool = cell_data.get_custom_data("Invariant") as bool
				
				var new_atlas_coords : Vector2i = level_tiles.get_cell_atlas_coords(cell)
				
				if not rotation_invariant:
					new_atlas_coords.y = (new_atlas_coords.y + 1) % 4 if not clockwise else posmod((new_atlas_coords.y - 1), 4) 
				
				tiles[cell] = [level_tiles.get_cell_source_id(cell), new_atlas_coords]
	
	level_tiles.clear()
	
	for cell in tiles:
		var new_coords = Vector2i(cell.y, width - 1 - cell.x) if not clockwise else Vector2i(height-1-cell.y, cell.x)
		level_tiles.set_cell(new_coords, tiles[cell][0], tiles[cell][1])
	
	var tmp = width
	width = height
	height = tmp

func get_tile_data() -> Array:
	var tile_data : Array = []
	for x in range(height):
		for y in range(width):
			var cell : Vector2i = Vector2i(x, y)
			if level_tiles.get_cell_source_id(cell) != -1 and level_tiles.get_cell_source_id(cell) != 2:
				tile_data.append({
					"position" : [cell.x, cell.y],
					"atlas_id" : level_tiles.get_cell_source_id(cell),
					"atlas_coords" : [
						level_tiles.get_cell_atlas_coords(cell).x, 
						level_tiles.get_cell_atlas_coords(cell).y]
					})
	
	return tile_data

func set_tiles(tile_data : Array):
	for tile in tile_data:
		var pos : Vector2i = Vector2i(
			tile[Global.LEVEL_TILE_DATA_POSITION][0],
			tile[Global.LEVEL_TILE_DATA_POSITION][1]
		)
		
		var atlas_id : int = tile[Global.LEVEL_TILE_DATA_ATLAS_ID]
		
		var atlas_coords : Vector2i = Vector2i(
			tile[Global.LEVEL_TILE_DATA_ATLAS_COORDS][0],
			tile[Global.LEVEL_TILE_DATA_ATLAS_COORDS][1]
		)
		
		level_tiles.set_cell(pos, atlas_id, atlas_coords)
	
