extends Node
class_name StateMachine

@export var init_state : State

var curr_state : State
var states : Dictionary[StringName, State] = {}

func _ready() -> void:
	for child in get_children():
		if child is State:
			states[child.name.to_lower()] = child
			print(child.name.to_lower())
			child.transition.connect(on_state_transition)
	
	if init_state:
		init_state.Enter()
		curr_state = init_state

func _process(delta: float) -> void:
	if curr_state:
		curr_state.Update(delta)

func _physics_process(delta: float) -> void:
	if curr_state:
		curr_state.Physics_Update(delta)

func on_state_transition(old_state : State, new_state_name : StringName):
	if old_state != curr_state:
		return
	
	var new_state : State = states.get(new_state_name.to_lower())
	if not new_state:
		return
	
	curr_state.Exit()
	
	new_state.Enter()
	curr_state = new_state
