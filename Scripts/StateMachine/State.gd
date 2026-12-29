@abstract

extends Node
class_name State

@warning_ignore("unused_signal")
signal transition(old_state : State, new_state_name)

@abstract
func Enter()

@abstract
func Exit()

@abstract
func Update(_delta : float)

@abstract
func Physics_Update(_delta : float)
