@abstract
class_name PaddleMovementBot
extends PaddleMovement
## Base class for PaddleMovement scripts for bot-controlled paddles.


## The target y-position that the paddle moves toward in [method move].
var target_position_y = 0

## The offset from [member target_position_y] that the paddle truly moves to. Used for aiming.
var target_offset_y = 0

## The maximum value of [member target_offset_y]. Determines spread in random aiming.
var maximum_target_offset_y = 0

## The future y-position of the ball when it reaches the edge of the ball bound.
var projected_ball_position_y = 0


## Updates [member projected_ball_position_y].
# This is a complicated geometry/trigonometry problem.
func update_projected_ball_position_y():
	# all positions are calculated relative to the ball bound
	var ball_position = game.ball.position - game.top_left_ball_bound.position
	var tan_ball_velocity_angle = game.ball.velocity.y / game.ball.velocity.x
	var horizontal_distance = game.ball_bound_dimensions.x - ball_position.x
	# these changes ensure that the algorithm works regardless of sign(game.ball.velocity.x)
	if game.ball.velocity.x < 0:
		tan_ball_velocity_angle = -tan_ball_velocity_angle
		horizontal_distance = game.ball_bound_dimensions.x - horizontal_distance
	var length_between_bounces = game.ball_bound_dimensions.y / tan_ball_velocity_angle
	var total_lengths_between_bounces = int(floor(horizontal_distance / length_between_bounces))
	# if total_lengths_between_bounces is odd:
	if total_lengths_between_bounces & 1 == 1:
		ball_position.y = game.ball_bound_dimensions.y - ball_position.y
		tan_ball_velocity_angle = -tan_ball_velocity_angle
	horizontal_distance = horizontal_distance - length_between_bounces * total_lengths_between_bounces
	var vertical_distance = horizontal_distance * tan_ball_velocity_angle
	projected_ball_position_y = ball_position.y + vertical_distance
	if projected_ball_position_y < 0 or projected_ball_position_y > game.ball_bound_dimensions.y:
		projected_ball_position_y = game.ball_bound_dimensions.y - fposmod(projected_ball_position_y, game.ball_bound_dimensions.y)
	# convert projected_ball_position_y into global coordinates
	projected_ball_position_y = game.top_left_ball_bound.position.y + projected_ball_position_y
