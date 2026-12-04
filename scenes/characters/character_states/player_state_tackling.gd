extends PlayerState
class_name PlayerStateTackling

const DURATION_TACKLE := 50
const GROUND_FRICTION := 100
var time_start_tackle:= Time.get_ticks_msec()
var tackle_finish = false
func _enter_tree() -> void:
	animation_player.play("tackle")
	print(player.velocity)
func _process(delta: float) -> void:
	if tackle_finish:
		if Time.get_ticks_msec() - time_start_tackle > DURATION_TACKLE:
				state_transition_requested.emit(Player.State.RECOVERING)
	else :
		player.velocity = player.velocity.move_toward(Vector2.ZERO,delta * GROUND_FRICTION)
		if player.velocity == Vector2.ZERO:
			tackle_finish = true
			time_start_tackle = Time.get_ticks_msec()
			
