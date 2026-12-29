class_name PlayerAirState
extends PlayerState

func Enter():
	pass

func Exit():
	pass

func Physics_Update(_delta : float):
	if not player.is_on_floor():
		player.velocity += player.gravity * _delta
	
	var direction := Input.get_axis("left", "right")
	if direction:
		player.velocity.x = direction * player.SPEED
	else:
		player.velocity.x = move_toward(player.velocity.x, 0, player.SPEED)
	
	if Input.is_action_just_pressed("start_rotation"):
		player.is_rotating = true
		transition.emit(self, Player.STATE_ROTATING_LEVEL)
	elif player.is_on_floor():
		transition.emit(self, Player.STATE_GROUND)

func Update(_delta : float):
	var direction : int = sign(player.velocity.x)
	if direction == -1:
		player.sprite.flip_h = true
	elif direction == 1:
		player.sprite.flip_h = false
	
	player.sprite.play(Player.ANIMATION_JUMP)
