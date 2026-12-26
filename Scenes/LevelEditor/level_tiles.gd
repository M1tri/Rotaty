class_name LevelTiles
extends TileMapLayer

signal tile_clicked(tile_pos : Vector2i, left_click : bool)

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		var mouse_event : InputEventMouseButton = event as InputEventMouseButton
		tile_clicked.emit(
			Vector2(local_to_map(get_local_mouse_position())), 
			mouse_event.button_index == MOUSE_BUTTON_LEFT
		)
