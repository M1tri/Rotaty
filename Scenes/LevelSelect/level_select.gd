class_name LevelSelect
extends Control

signal load_level(level_path : String)

var levels : Array[String] = []
@onready var level_list : VBoxContainer = $Panel/VBoxContainer

func _ready() -> void:
	var level_dir = DirAccess.open(Global.LEVEL_DATA_DIRECTORY)
	
	level_dir.list_dir_begin()
	var file_name = level_dir.get_next()
	while file_name != "":
		if file_name.ends_with(".lvl"):
			levels.append(file_name)
		file_name = level_dir.get_next()
	
	for level in levels:
		var button : Button = Button.new()
		button.text = level
		level_list.add_child(button)
		button.pressed.connect(func (): load_level.emit(level))
