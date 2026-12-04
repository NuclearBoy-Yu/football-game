extends PlayerState
class_name PlayerStateRecovering

const DURATION_RECOVERING:=300

var time_start_recovering = Time.get_ticks_msec()

func _enter_tree() -> void:
	player.velocity = Vector2.ZERO
	animation_player.play('recover')

func _process(_delta: float) -> void:
	if Time.get_ticks_msec() - time_start_recovering > DURATION_RECOVERING:
		state_transition_requested.emit(Player.State.MOVING)
