@abstract
class_name PaddleMovementBotPossible
extends PaddleMovementBot
## Base class for PaddleMovement scripts for bot-controlled paddles with "possible" bot difficulties.
## "Possible" includes Easy, Normal, and Hard.

# Defensive strategy:
# 	Do not stay centered.
# 	Wait until the ball is within reaction_distance to start moving toward game.ball.position.y.
# 	Wait until the ball is within precision_distance to start moving toward projected_position_y.
# Offensive strategy:
# 	Hit the ball at a random angle with spread determined by maximum_target_offset_y.


## The distance from the ball to the paddle at which the paddle starts to move toward [member game.ball.position.y].
var reaction_distance = 0

## The reaction distance at the start of the rally.
var initial_reaction_distance = 0

## The reaction distance is decremented by this value every time the ball hits a paddle.
var reaction_distance_rally_decrement = 0

## The distance from the ball to the paddle at which the paddle moves toward [member projected_ball_position_y].
var precision_distance = 0

## The minimum precision distance.
var minimum_precision_distance = 0

## The precision distance increases with [method game.ball.velocity.angle] up to this value.
var precision_distance_angle_increase = 0


func move(delta: float) -> void:
	if game.ball_active:
		if paddle.player == game.defending_player:
			var ball_distance_x = abs(game.ball.position.x - paddle.position.x)
			if ball_distance_x <= reaction_distance:
				if ball_distance_x <= precision_distance:
					target_position_y = projected_ball_position_y + target_offset_y
				else:
					target_position_y = game.ball.position.y + target_offset_y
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
		reaction_distance = initial_reaction_distance - reaction_distance_rally_decrement * game.rally_count
		precision_distance = minimum_precision_distance + precision_distance_angle_increase * \
				abs(game.ball.velocity).angle() / game.ball.maximum_angle
