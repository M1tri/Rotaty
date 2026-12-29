class_name PlayerRotatingLevelState
extends PlayerState

var saved_player_velocity : Vector2

func Enter():
	player.start_level_rotation()
	saved_player_velocity = player.velocity
	player.velocity = Vector2.ZERO

func Exit():
	player.velocity = saved_player_velocity

func Physics_Update(_delta : float):
	return

func Update(_delta : float):
	if Input.is_action_just_pressed("rotate_level_anticlockwise"):
		player.rotate_level()
	elif Input.is_action_just_pressed("rotate_level_clockwise"):
		player.rotate_level(true)
	elif Input.is_action_just_pressed("confirm_rotation"):
		player.confirm_rotation()
		
		if player.is_on_floor():
			transition.emit(self, Player.STATE_GROUND)
		else:
			transition.emit(self, Player.STATE_AIR)
