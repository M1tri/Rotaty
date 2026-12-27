extends VBoxContainer

@onready var tiles : LevelTiles = $LevelTiles

func _draw() -> void:
	update_tiles_position()

func update_tiles_position():
	tiles.position = self.size / 2
	tiles.position -= Vector2((tiles.width / 2.0) * 16, (tiles.height / 2.0) * 16)
