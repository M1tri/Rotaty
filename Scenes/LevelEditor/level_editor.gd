extends Node2D

@onready var buttons_vbox : VBoxContainer = $GUI/HBoxContainer/Buttons
@onready var cursor_sprite : Sprite2D = $CursorSprite

@onready var level_tiles_container = $GUI/HBoxContainer/LevelTilesContainer
@onready var level_tiles : EditorLevelTiles = $GUI/HBoxContainer/LevelTilesContainer/LevelTiles

@onready var tile_grid : TileGrid = $GUI/HBoxContainer/Buttons/Tiles/TileGridExtras

@onready var level_name_text_edit : LineEdit = $GUI/HBoxContainer/Buttons/SaveButtonContainer/TextEdit

const MAX_LEVEL_SIZE : int = 63
const MIN_LEVEL_SIZE : int = 15

var level_size : int = 15

var selected_tile_src_id : int = -1
var selected_tile_atlass_coords : Vector2i = Vector2i.ZERO

func _ready() -> void:
	update_level_size()
	level_tiles.tile_hovered.connect(tile_hovered)
	level_tiles.tile_clicked.connect(tile_clicked)
	
	tile_grid.tile_selected.connect(tile_selected)
	read_tiles_from_index()
	for tile in tiles:
		tile_grid.add_tile_to_grid(tile)
	
	level_tiles.place_cell(spawn_tile, START_ICON_ATLAS, Vector2i.ZERO)

func _process(_delta: float) -> void:
	cursor_sprite.position = get_global_mouse_position()

func _input(event: InputEvent) -> void:
	if event is InputEventKey and event.is_pressed() and not event.is_echo():
		var key : InputEventKey = event as InputEventKey
		if key.keycode == KEY_Q:
			buttons_vbox.visible = !buttons_vbox.visible
		elif key.keycode == KEY_B:
			level_tiles.toggle_grid()
		elif key.keycode == KEY_R:
			level_tiles.rotate_tiles()

func tile_selected(atlas_id : int, atlas_coords : Vector2i, texture : ImageTexture):
	selected_tile_src_id = atlas_id
	selected_tile_atlass_coords = atlas_coords
	
	cursor_sprite.texture = texture

func _on_level_size_up_pressed() -> void:
	if level_size < MAX_LEVEL_SIZE:
		
		level_tiles.level_tiles.size_up()
		
		level_size += 2
		update_level_size()

func _on_level_size_down_pressed() -> void:
	if level_size > MIN_LEVEL_SIZE:
		level_tiles.level_tiles.size_down()
		
		level_size -= 2
		update_level_size()

func update_level_size():
	level_tiles_container.update_tiles_position()

func tile_hovered(tile_pos : Vector2i):
	if tile_pos.x < 0 or tile_pos.x >= level_size:
		return
	
	if tile_pos.y < 0 or tile_pos.y >= level_size:
		return
	
	if selected_tile_src_id == START_ICON_ATLAS:
		return
	
	if tile_pos == spawn_tile:
		return
	
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		level_tiles.place_cell(tile_pos, selected_tile_src_id, selected_tile_atlass_coords)
	elif Input.is_mouse_button_pressed(MOUSE_BUTTON_RIGHT):
		level_tiles.delete_cell(tile_pos)

func tile_clicked(tile_pos : Vector2i, left_click : bool):
	if tile_pos.x < 0 or tile_pos.x >= level_size:
		return
	
	if tile_pos.y < 0 or tile_pos.y >= level_size:
		return
	
	if tile_pos == spawn_tile:
		return
	
	if left_click:
		level_tiles.place_cell(tile_pos, selected_tile_src_id, selected_tile_atlass_coords)
		if selected_tile_src_id == START_ICON_ATLAS:
			if spawn_tile != tile_pos:
				level_tiles.delete_cell(spawn_tile)
			spawn_tile = tile_pos
	else:
		level_tiles.delete_cell(tile_pos)

const TILE_PATH : String = "path"
const TILE_ATLAS_ID : String = "atlas_id"
const TILE_ATLAS_COORDS : String = "atlas_coords"

var tiles : Array[EditorTile] = []

func read_tiles_from_index():
	tiles.clear()
	
	var index = FileAccess.open("res://Assets/Tileset/editor-sprites/index.json", FileAccess.READ)
	var raw_tile_data = JSON.parse_string(index.get_as_text())["sprites"]
	
	for tile_data in raw_tile_data:
		var tile : EditorTile = EditorTile.new(tile_data[TILE_PATH], tile_data[TILE_ATLAS_ID], tile_data[TILE_ATLAS_COORDS])
		tiles.append(tile) 

func _on_button_pressed() -> void:
	const levels_folder_path : String = "res://Data/Levels/"
	
	var level_name : String = level_name_text_edit.text
	var version : int = 1
	
	var level_data : Dictionary = {
		"name" : level_name,
		"version" : version,
		"width" : level_size,
		"height" : level_size,
		"tiles" : level_tiles.get_tile_data(),
		"spawn_tile" : [spawn_tile.x, spawn_tile.y]
	}
	
	var json = JSON.stringify(level_data, "\t")
	var file = FileAccess.open(levels_folder_path + level_name + ".lvl", FileAccess.WRITE)
	file.store_string(json)
	file.close()

const START_ICON_ATLAS : int = 2

var spawn_tile : Vector2i = Vector2i(0, 0)
func _on_set_spawn_button_pressed() -> void:
	var texture = ImageTexture.create_from_image(load("res://Assets/Tileset/editor-sprites/start_sprite.png"))
	cursor_sprite.texture = texture
	selected_tile_src_id = START_ICON_ATLAS
	selected_tile_atlass_coords = Vector2i.ZERO
	
