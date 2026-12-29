class_name PlayerGroundState
extends PlayerState

func Enter():
	pass

func Exit():
	pass

func Physics_Update(_delta : float):
	if Input.is_action_just_pressed("jump") and player.is_on_floor():
		player.velocity.y = player.JUMP_VELOCITY
	
	var direction := Input.get_axis("left", "right")
	if direction:
		player.velocity.x = direction * player.SPEED
	else:
		player.velocity.x = move_toward(player.velocity.x, 0, player.SPEED)
	
	if Input.is_action_just_pressed("start_rotation"):
		player.is_rotating = true
		transition.emit(self, Player.STATE_ROTATING_LEVEL)
	elif not player.is_on_floor():
		transition.emit(self, Player.STATE_AIR)

func Update(_delta : float):
	var direction : int = sign(player.velocity.x)
	if direction == -1:
		player.sprite.flip_h = true
	elif direction == 1:
		player.sprite.flip_h = false
	
	if player.velocity.x != 0:
		player.sprite.play(Player.ANIMATION_RUN)
	else:
		player.sprite.play(Player.ANIMATION_IDLE)
