class_name PaddleMovementBotImpossible
extends PaddleMovementBot
## PaddleMovement script for bot-controlled paddles with Impossible bot difficulty.

# Defensive strategy:
# 	Stay centered.
# 	Wait until the last possible moment to start moving toward projected_ball_position_y.
# Offensive strategy:
# 	Hit the ball at a random angle with maximum possible spread.


## The distance from the ball to the paddle at which the paddle starts to move toward [member projected_ball_position_y].
var reaction_distance = 0


func _init(game_val: Node2D, paddle_val: AnimatableBody2D) -> void:
	super(game_val, paddle_val)
	maximum_target_offset_y = 70

func move(delta: float) -> void:
	if (
		game.ball_active and
		paddle.player == game.defending_player and
		abs(paddle.position.x - game.ball.position.x) <= reaction_distance + 60
	):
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
		reaction_distance = calculate_minimum_reaction_distance(projected_ball_position_y + target_offset_y)

## Returns the minimum possible reaction_distance to reach [param future_target_position_y] in time.
func calculate_minimum_reaction_distance(future_target_position_y: float) -> float:
	var ball_movement_speed_x = abs(game.ball.velocity.x)
	var y_distance = abs((future_target_position_y) - paddle.position.y)
	var x_distance = ball_movement_speed_x / movement_speed * y_distance
	return x_distance
