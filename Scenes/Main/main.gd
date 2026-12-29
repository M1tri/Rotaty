extends Node2D

var width : int = -1
var height : int = -1

@onready var world : Node2D = $World
@onready var subviewport_container : SubViewportContainer = $SubViewportContainer
@onready var preview_texture : Node2D = $PreviewTexture
@onready var UI : CanvasLayer = $UI

@onready var level_tiles : LevelTiles = $World/LevelTiles
@onready var player : Player = $World/Player

@onready var subviewport : SubViewport = $SubViewportContainer/SubViewport

@onready var preview_texture_rect : TextureRect = $PreviewTexture/PreviewTexture

@onready var level_select : LevelSelect = $UI/LevelSelect

func _ready() -> void:
	player.paused = true
	
	player.signal_start_rotating.connect(begin_rotating)
	player.signal_rotate_level.connect(rotate_preview)
	player.signal_confirm_rotation.connect(confirm_rotation)
	
	level_select.load_level.connect(load_level)

func begin_rotating():
	for child in subviewport.get_children():
		child.queue_free()
	
	var preview : TileMapLayer = level_tiles.level_tiles.duplicate()
	subviewport.add_child(preview)
	
	subviewport.size = Vector2(width * 16, height * 16)
	
	await RenderingServer.frame_post_draw
	
	var texture = ImageTexture.create_from_image(subviewport.get_texture().get_image())
	
	for child in subviewport.get_children():
		child.queue_free()
	
	level_tiles.hide()
	preview_texture_rect.texture = texture
	preview_texture_rect.pivot_offset = Vector2(width * 16, height * 16) / 2

func rotate_preview(clockwise : bool):
	level_tiles.rotate_tiles(clockwise)
	var angle : float = -PI/2 if not clockwise else PI/2
	var rotation_tween : Tween = create_tween()
	rotation_tween.tween_property(
		preview_texture_rect,
		"rotation",
		preview_texture_rect.rotation + angle,
		.5
	)

func confirm_rotation():
	preview_texture_rect.texture = null
	preview_texture_rect.rotation = 0
	level_tiles.show()

func load_level(level_path : String):
	var json : String = FileAccess.open(Global.LEVEL_DATA_DIRECTORY + level_path, FileAccess.READ).get_as_text()
	var level_data : Dictionary = JSON.parse_string(json)
	
	width = level_data[Global.LEVEL_DATA_WIDTH]
	height = level_data[Global.LEVEL_DATA_HEIGHT]
	
	level_tiles.set_tiles(level_data[Global.LEVEL_DATA_TILES])
	
	UI.hide()
	world.show()
	subviewport_container.show()
	preview_texture.show()
	
	var spawn_tile : Vector2i = Vector2i(
		level_data[Global.LEVEL_DATA_SPAWN_TILE][0],
		level_data[Global.LEVEL_DATA_SPAWN_TILE][1]
	)  
	
	player.position = 16 * spawn_tile
	player.paused = false
