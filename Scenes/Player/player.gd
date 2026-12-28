class_name Player
extends CharacterBody2D

const SPEED = 300.0
const JUMP_VELOCITY = -400.0

signal start_rotating
signal rotate_level
signal confirm_rotation

var is_rotating : bool = false

var paused : bool = true

func _physics_process(delta: float) -> void:
	if paused:
		return
	
	if is_rotating:
		if Input.is_action_just_pressed("rotate_level"):
			rotate_level.emit()
		elif Input.is_action_just_pressed("confirm_rotation"):
			confirm_rotation.emit()
			is_rotating = false
		return
	
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	
	if Input.is_action_just_pressed("rotate_level"):
		is_rotating = true
		start_rotating.emit()
	
	move_and_slide()
