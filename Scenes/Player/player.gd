class_name Player
extends CharacterBody2D

const STATE_INACTIVE : String = "playerinactivestate"
const STATE_GROUND : String = "playergroundstate"
const STATE_ROTATING_LEVEL : String = "playerrotatinglevelstate"
const STATE_AIR : String = "playerairstate"

const SPEED = 300.0
const JUMP_VELOCITY = -400.0

signal signal_start_rotating
signal signal_rotate_level(clockwise : bool)
signal signal_confirm_rotation

var is_rotating : bool = false

var paused : bool = true

const ANIMATION_IDLE : StringName = "idle"
const ANIMATION_RUN : StringName = "run"
const ANIMATION_JUMP : StringName = "jump"

const gravity : Vector2 = Vector2(0, 980)

@onready var sprite : AnimatedSprite2D = $AnimatedSprite

func _physics_process(_delta: float) -> void:
	move_and_slide()

func start_level_rotation():
	signal_start_rotating.emit()

func rotate_level(clockwise : bool = false):
	signal_rotate_level.emit(clockwise)

func confirm_rotation():
	signal_confirm_rotation.emit()
