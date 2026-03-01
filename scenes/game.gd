extends Node2D
## The game.


const ball_scene = preload("res://scenes/ball.tscn")
const countdown_menu_scene = preload("res://scenes/user_interface/countdown_menu.tscn")

## A player must reach this score to win. The game exits to the main menu after a player wins.
const score_to_win = 5

## A random number generator.
var random_number_generator = RandomNumberGenerator.new()

## The player toward whom the ball is moving. 0 for Player 1, and 1 for Player 2.
var defending_player = 0

## The player who just hit the ball. 0 for Player 1, and 1 for Player 2.
var attacking_player = 1

## The scores of the respective players.
var player_scores = [0, 0]

## True if the ball is in play.
var ball_active = false

## The ball. Null if the ball is not in play.
var ball = null

## The rally count. Incremented every time the ball hits a paddle.
var rally_count = 0

## True if [member globals.player_count] == 0 and [member globals.bot_difficulty] == 3.[br]
## If true, the ball speed increases without bound and PaddleMovementBotOptimal scripts are used.
var impossible_bot_standoff = false

@onready var globals := $"/root/Globals"
@onready var scene_transition_manager := $"/root/SceneTransitionManager"
@onready var top_left_ball_bound := $"%TopLeftBallBound"
@onready var bottom_right_ball_bound := $"%BottomRightBallBound"
@onready var paddles := [$%Paddle1, $%Paddle2]
@onready var balls := $%Balls
@onready var countdown_menus := $%CountdownMenus
@onready var game_user_interface := $%GameUserInterface

# The "ball bound" is used throughout the code and refers to the bounds placed on the center of the ball by
# the paddles and borders. It defines the true gameplay region and is useful for mathematical calculations.

## The dimensions of the ball bound.
@onready var ball_bound_dimensions = bottom_right_ball_bound.position - top_left_ball_bound.position

## The global position of the center of the ball bound.
@onready var ball_bound_center_position = (top_left_ball_bound.position + bottom_right_ball_bound.position) / 2


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# determine if this game is an Impossible Bot Standoff
	if globals.player_count == 0 and globals.bot_difficulty == 3:
		impossible_bot_standoff = true
	# set up paddle movement scripts
	if impossible_bot_standoff:
		var optimal_bot_paddle_movement_script = preload("res://scripts/paddle_movement/paddle_movement_bot_optimal.gd")
		for paddle in paddles:
			paddle.set_movement_script(optimal_bot_paddle_movement_script.new(self, paddle))
	else:
		var player_paddle_movement_script = preload("res://scripts/paddle_movement/paddle_movement_player.gd")
		var bot_difficulty_paddle_movement_scripts = {
			0: preload("res://scripts/paddle_movement/paddle_movement_bot_easy.gd"),
			1: preload("res://scripts/paddle_movement/paddle_movement_bot_normal.gd"),
			2: preload("res://scripts/paddle_movement/paddle_movement_bot_hard.gd"),
			3: preload("res://scripts/paddle_movement/paddle_movement_bot_impossible.gd")
		}
		if globals.player_count == 0:
			paddles[0].set_movement_script(bot_difficulty_paddle_movement_scripts.get(globals.bot_difficulty).new(self, paddles[0]))
		else:
			paddles[0].set_movement_script(player_paddle_movement_script.new(self, paddles[0], "player_1_up", "player_1_down"))
		if globals.player_count <= 1:
			paddles[1].set_movement_script(bot_difficulty_paddle_movement_scripts.get(globals.bot_difficulty).new(self, paddles[1]))
		else:
			paddles[1].set_movement_script(player_paddle_movement_script.new(self, paddles[1], "player_2_up", "player_2_down"))
	# create countdown menu
	var countdown_menu = create_countdown_menu("Game Start")
	countdown_menu.connect("timeout", serve_ball)

## Creates and returns a countdown menu.
func create_countdown_menu(title: String) -> CanvasLayer:
	var countdown_menu = countdown_menu_scene.instantiate()
	countdown_menus.add_child(countdown_menu)
	countdown_menu.initialize(title)
	return countdown_menu

## Begins gameplay by spawning a ball at the center of the screen moving toward defending_player.
func serve_ball() -> void:
	# create ball
	ball = ball_scene.instantiate()
	ball.initialize(self, globals.player_x_directions[defending_player])
	balls.add_child(ball)
	ball.connect("hit_paddle", _on_ball_hit_paddle)
	ball_active = true
	# update paddles
	for paddle in paddles:
		paddle.movement_script.on_ball_trajectory_changed()

## Intended to be called when the ball enters a scoring zone.
func _on_scoring_zone_body_entered(_body: Node2D) -> void:
	# remove ball
	ball_active = false
	ball.queue_free()
	ball = null
	# update score
	player_scores[attacking_player] += 1
	# update user interface
	game_user_interface.update_score(attacking_player, player_scores[attacking_player])
	# game not over
	if player_scores[attacking_player] < score_to_win:
		var countdown_menu = create_countdown_menu("Player " + str(attacking_player + 1) + " Scores!\nRally: " + str(rally_count))
		countdown_menu.connect("timeout", serve_ball)
	# game over
	else:
		var countdown_menu = create_countdown_menu("Player " + str(attacking_player + 1) + " Wins!\nRally: " + str(rally_count))
		countdown_menu.connect("timeout", scene_transition_manager.transition_to_main_menu)
	# reset rally_count
	rally_count = 0
	# update user interface
	game_user_interface.update_rally_count(rally_count)
	# update paddles
	for paddle in paddles:
		paddle.movement_script.on_ball_entered_scoring_zone()

## Intended to be called when the ball hits a paddle.
func _on_ball_hit_paddle() -> void:
	# swap defending_player and attacking_player
	var temp = defending_player
	defending_player = attacking_player
	attacking_player = temp
	# update rally_count
	rally_count += 1
	# update user interface
	game_user_interface.update_rally_count(rally_count)
	game_user_interface.bounce_rally_count(rally_count)
	# update paddles
	for paddle in paddles:
		paddle.movement_script.on_ball_hit_paddle()
	# update bots
	for paddle in paddles:
		paddle.movement_script.on_ball_trajectory_changed()
