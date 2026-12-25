extends Node2D

@onready var terrain : Terrain = $Terrain


func _on_timer_timeout() -> void:
	terrain.rotate_tiles()
