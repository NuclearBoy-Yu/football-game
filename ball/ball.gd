extends AnimatableBody2D
class_name Ball

enum State{CARRIED, FREEDOM,SHOT}
@onready var player_detection_area: Area2D = $PlayerDetectionArea
@onready var animation_player: AnimationPlayer = $AnimationPlayer

var curren_state:BallState = null
var velocity := Vector2.ZERO
var state_factory:=BallStateFactory.new()
var carrier:Player = null
func _ready() -> void:
	switch_state(Ball.State.FREEDOM)
func  switch_state(state:Ball.State)->void:
	if curren_state != null:
		curren_state.queue_free()
	curren_state = state_factory.get_fresh_state(state)
	curren_state.setup(self, player_detection_area,carrier,animation_player)
	curren_state.state_transition_requested.connect(switch_state.bind())
	curren_state.name = "BallStateMachine:" + str(state)
	call_deferred("add_child",curren_state)
