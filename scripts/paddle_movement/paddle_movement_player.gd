extends PaddleMovement
class_name PaddleMovementPlayer
## PaddleMovement script for player-controlled paddles.


## The up input action.
var input_up: StringName

## The down input action.
var input_down: StringName


func _init(game_val: Node2D, paddle_val: AnimatableBody2D, input_up_val: StringName, input_down_val: StringName) -> void:
	super(game_val, paddle_val)
	input_up = input_up_val
	input_down = input_down_val

func move(delta: float) -> void:
	var movement_direction = Input.get_vector("none", "none", input_up, input_down)
	var velocity = movement_direction * movement_speed
	paddle.move_and_collide(velocity * delta)

func on_ball_trajectory_changed() -> void:
	pass
