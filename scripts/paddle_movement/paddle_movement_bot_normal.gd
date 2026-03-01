class_name PaddleMovementBotNormal
extends PaddleMovementBotPossible
## PaddleMovement script for bot-controlled paddles with Normal bot difficulty.


func _init(game_val: Node2D, paddle_val: AnimatableBody2D) -> void:
	super(game_val, paddle_val)
	maximum_target_offset_y = 50
	initial_reaction_distance = game.ball_bound_dimensions.x * 2 / 3
	reaction_distance_rally_decrement = 10
	minimum_precision_distance = game.ball_bound_dimensions.x / 6
	precision_distance_angle_increase = 300
