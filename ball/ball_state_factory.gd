extends Node
class_name BallStateFactory


var states:Dictionary

func _init() -> void:
	states = {
		Ball.State.FREEDOM:BallStateFreedom,
		Ball.State.CARRIED:BallStateCarried,
		Ball.State.SHOT:BallStateShot
	}
func get_fresh_state(state:Ball.State) -> BallState:
	assert(states.has(state),"state is no exist!")
	return states.get(state).new()
