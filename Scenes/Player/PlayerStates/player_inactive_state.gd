class_name PlayerInactiveState
extends PlayerState

func Enter():
	return

func Exit():
	return

func Physics_Update(_delta : float):
	return

func Update(_delta : float):
	if not player.paused:
		transition.emit(self, Player.STATE_GROUND)
