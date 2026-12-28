class_name TileGrid
extends GridContainer

const TILE_DATA_PATH : String = "res://Assets/Tileset/editor-sprites/"

signal tile_selected(atlas_id : int, atlas_coords : Vector2i, texture : ImageTexture)

func add_tile_to_grid(tile : EditorTile):
	var tile_button : Button = Button.new()
	tile_button.custom_minimum_size = Vector2(32, 32)
	
	var tile_texture_image : Image = load(TILE_DATA_PATH + tile.path)
	var tile_texture : ImageTexture = ImageTexture.create_from_image(tile_texture_image)
	
	var tile_texture_rect : TextureRect = TextureRect.new()
	tile_texture_rect.custom_minimum_size = Vector2(32, 32)
	tile_texture_rect.expand_mode = TextureRect.EXPAND_KEEP_SIZE
	tile_texture_rect.stretch_mode = TextureRect.STRETCH_SCALE
	tile_texture_rect.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	tile_texture_rect.texture = tile_texture
	
	add_child(tile_button)
	tile_button.add_child(tile_texture_rect)
	
	tile_button.pressed.connect(
		func (): tile_selected.emit(tile.atlas_id, tile.atlas_coords, tile_texture)
	)
