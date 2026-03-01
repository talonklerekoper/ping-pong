@abstract
class_name PaddleMovement
extends Resource
## Base class for PaddleMovement scripts.
## PaddleMovement scripts are used to define the movement behavior of paddles,
## whether controlled by a player or a bot.


## The movement speed at the start of the rally.
const initial_movement_speed = 750

## The movement speed is incremented by this value every time the ball hits a paddle.
const on_ball_hit_paddle_movement_speed_increment = 13

## The maximum movement speed.
const maximum_movement_speed = initial_movement_speed + 40 * on_ball_hit_paddle_movement_speed_increment

## The primary game node.
var game: Node2D

## The paddle that the script is attached to.
var paddle: AnimatableBody2D

## The movement speed.
var movement_speed = initial_movement_speed


func _init(game_val: Node2D, paddle_val: AnimatableBody2D) -> void:
	game = game_val
	paddle = paddle_val

## Moves the paddle according to the specified behavior.[br]
## Intended to be called in the paddle's _process() function.
@abstract func move(delta: float) -> void

## Intended to be called when the ball's trajectory changes.[br]
## Ensure that all game variables are updated before calling.
@abstract func on_ball_trajectory_changed() -> void

## Intended to be called when the ball hits any paddle (not necessarily this object's `paddle` property).
func on_ball_hit_paddle() -> void:
	movement_speed = min(movement_speed + on_ball_hit_paddle_movement_speed_increment, maximum_movement_speed)

## Intended to be called when the ball enters a scoring zone.
func on_ball_entered_scoring_zone() -> void:
	movement_speed = initial_movement_speed
