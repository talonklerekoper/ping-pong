class_name PaddleMovementBotOptimal
extends PaddleMovementBot
## PaddleMovement script for bot-controlled paddles with Impossible bot difficulty.
## Only used in an Impossible Bot Standoff, to avoid reaction_distance
## mistakes caused by the unbounded ball speed in this case.

# Defensive strategy:
# 	Stay centered.
# 	Move toward projected_ball_position_y.
# Offensive strategy:
# 	Hit the ball at a random angle with maximum possible spread.


func _init(game_val: Node2D, paddle_val: AnimatableBody2D) -> void:
	super(game_val, paddle_val)
	maximum_target_offset_y = 70

func move(delta: float) -> void:
	if game.ball_active and paddle.player == game.defending_player:
		target_position_y = projected_ball_position_y + target_offset_y
	else:
		target_position_y = game.ball_bound_center_position.y
	var movement_direction = Vector2(0, sign(target_position_y - paddle.position.y))
	var velocity = movement_direction * movement_speed
	if abs((velocity * delta).y) <= abs(target_position_y - paddle.position.y):
		paddle.move_and_collide(velocity * delta)

func on_ball_trajectory_changed() -> void:
	if paddle.player == game.defending_player:
		target_offset_y = game.random_number_generator.randf_range(-maximum_target_offset_y, maximum_target_offset_y)
		update_projected_ball_position_y()
