class_name EditorTile
extends RefCounted

var path : String
var atlas_id : int
var atlas_coords : Vector2i

func _init(_path : String, _atlas_id : int, _atlas_coords : Array) -> void:
	path = _path
	atlas_id = _atlas_id
	atlas_coords = Vector2i(_atlas_coords[0], _atlas_coords[1])
