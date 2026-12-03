extends CharacterBody2D
class_name Player

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var player_sprite: Sprite2D = $PlayerSprite

enum ControlScheme{CPU,P1,P2}
enum State{MOVING,TACKLING,RECOVERING}

@export var control_scheme : ControlScheme
@export var speed : float = 80
 

var current_state:PlayerState = null
var heading:=Vector2.RIGHT
var state_factory:=PlayerStateFactory.new()

func _ready() -> void:
	switch_states(State.MOVING)

func _process(_delta: float) -> void:
	

	move_and_slide()

func switch_states(state:State)->void:
	if current_state!=null:
		current_state.queue_free()
	current_state = state_factory.get_fresh_state(state)
	current_state.setup(self,animation_player)
	current_state.state_transition_requested.connect(switch_states.bind())
	current_state.name = "PlayerStateMachine:" + str(state)
	call_deferred("add_child",current_state)
	

	

func set_movement_animation() -> void:
	if velocity.length() > 0:
		animation_player.play("run")
	else:
		animation_player.play("idle")
		

func set_heading()->void:
	if velocity.x < 0:
		player_sprite.flip_h = true
		heading = Vector2.LEFT
	elif velocity.x > 0 :
		player_sprite.flip_h = false 
		heading = Vector2.RIGHT
	 
