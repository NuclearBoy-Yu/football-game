extends BallState
class_name BallStateCarried

const OFFSET_FROM_CARRIER := Vector2(10,2)
var dribble_frequncy:=10.0
var dribble_intensity:=3.0
var dribble_time:=0.0
func _enter_tree() -> void:
	assert(carrier!=null,"carrier is not exist!")

func _process(delta: float) -> void:
	var vx := 0.0
	dribble_time+=delta
	
	if carrier.velocity == Vector2.ZERO:
		
		animation_player.play('idle')
	else:
		if carrier.velocity.x!=0:
			vx = cos(dribble_time * dribble_frequncy) * dribble_intensity
		if carrier.heading.x >= 0:
			animation_player.play('roll')
			animation_player.advance(0)
		elif carrier.heading.x < 0 :
			animation_player.play_backwards('roll')
			animation_player.advance(0)
	ball.position = carrier.position + Vector2(vx + carrier.heading.x * OFFSET_FROM_CARRIER.x, OFFSET_FROM_CARRIER.y)
