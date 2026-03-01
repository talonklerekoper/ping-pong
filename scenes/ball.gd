extends AnimatableBody2D
## The game's ball. Moves every frame and bounces off of borders and paddles.


## Emitted when the ball hits a paddle.
signal hit_paddle()

## The center of the screen. Assumes a 1920x1080 viewport.
const screen_center = Vector2(1920 / 2.0, 1080 / 2.0)

## The speed at the start of the rally.
const initial_speed = 1000

## The speed is incremented by this amount every time the ball hits a paddle.
const paddle_hit_speed_increment = 50

## The maximum speed. Disregarded in Impossible Bot Standoffs.
const maximum_speed = initial_speed + paddle_hit_speed_increment * 40

## The maximum angle that the ball can start with.
const maximum_initial_angle = PI / 12

## The maximum angle at which the ball can bounce off of a paddle.
const maximum_angle = PI / 3

## The primary game node.
var game: Node2D

## Input: Normalized y-offset from a paddle (values from -1 to 1).[br]
## Output: Angle at which to bounce off of the paddle.[br]
## Assumes movement in the positive x direction. Manually adjust otherwise.
var paddle_bounce_angle_curve: Curve = preload("res://resources/paddle_bounce_angle_curve.tres")

## The speed. Should always be equivalent to [method velocity.length].
var speed = initial_speed

## The velocity.
var velocity = Vector2(0, 0)

@onready var globals := $"/root/Globals"
@onready var trail := $%Trail


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	trail.emitting = globals.ball_trail_visible

## Intended to be called immediately after instantiation.[br]
## Prepares the ball for gameplay.
func initialize(game_val: Node2D, initial_x_direction: int) -> void:
	game = game_val
	position = screen_center
	var starting_angle = game.random_number_generator.randf_range(-maximum_initial_angle, maximum_initial_angle)
	velocity = Vector2(cos(starting_angle) * initial_x_direction, sin(starting_angle)) * initial_speed

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var collision = move_and_collide(velocity * delta)
	if collision:
		var collider = collision.get_collider() as CollisionObject2D
		# collision with a border
		if collider.get_collision_layer_value(1):
			velocity.y *= -1
		# collision with a paddle
		elif collider.get_collision_layer_value(2):
			# collision with the edge of a paddle
			if abs(collision.get_normal().x) == 1:
				# This check is necessary to prevent a bug where the ball could
				# detect a paddle collision with the back of a paddle.
				if collision.get_normal().x == globals.player_x_directions[game.attacking_player]:
					var bounce_angle = get_bounce_angle(position.y - collider.position.y)
					var new_direction = Vector2(cos(bounce_angle) * sign(collision.get_normal().x), sin(bounce_angle))
					# disregard maximum speed in Impossible Bot Standoffs
					if game.impossible_bot_standoff:
						speed = speed + paddle_hit_speed_increment
					else:
						speed = min(speed + paddle_hit_speed_increment, maximum_speed)
					velocity = new_direction * speed
					emit_signal("hit_paddle")
			# collision with the bottom of a paddle
			else:
				velocity.y *= -1

## Returns the angle at which to bounce off of a paddle.[br]
## Uses outputs from [member paddle_bounce_angle_curve].
func get_bounce_angle(offset_from_paddle_y: float) -> float:
	var normalized_offset = clamp(offset_from_paddle_y / 72.5, -1, 1)
	return paddle_bounce_angle_curve.sample(normalized_offset)
