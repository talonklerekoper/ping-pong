extends CanvasLayer
## The options menu.

@onready var globals := $"/root/Globals"
@onready var scene_transition_manager := $"/root/SceneTransitionManager"
@onready var player_count_button := $%PlayerCountButton
@onready var bot_difficulty_button := $%BotDifficultyButton
@onready var ball_trail_button := $%BallTrailButton
@onready var back_button := $%BackButton

## Button texts associated with each value of globals.player_count.
const player_count_button_texts = {
	0: "Bots Only",
	1: "1 Player",
	2: "2 Players"
}

## Button texts associated with each value of globals.bot_difficulty.
const bot_difficulty_button_texts = {
	0: "Bot Difficulty: Easy",
	1: "Bot Difficulty: Normal",
	2: "Bot Difficulty: Hard",
	3: "Bot Difficulty: Impossible"
}

## Button texts associated with each value of globals.ball_trail_visible.
const ball_trail_button_texts = {
	false: "Ball Trail: Off",
	true: "Ball Trail: On"
}

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	update_player_count_button_text()
	update_ball_trail_button_text()
	update_bot_difficulty_button_text()

## Updates [member player_count_button.text] to reflect [member globals.player_count].
func update_player_count_button_text() -> void:
	player_count_button.text = player_count_button_texts.get(globals.player_count)

## Updates [member bot_difficulty_button.text] to reflect [member globals.bot_difficulty].
func update_bot_difficulty_button_text() -> void:
	bot_difficulty_button.text = bot_difficulty_button_texts.get(globals.bot_difficulty)

## Updates [member ball_trail_button.text ] to reflect [member globals.ball_trail_visible].
func update_ball_trail_button_text() -> void:
	ball_trail_button.text = ball_trail_button_texts.get(globals.ball_trail_visible)

func _on_player_count_button_pressed() -> void:
	globals.player_count += 1
	if globals.player_count > 2:
		globals.player_count = 0
	update_player_count_button_text()

func _on_bot_difficulty_button_pressed() -> void:
	globals.bot_difficulty += 1
	if globals.bot_difficulty > 3:
		globals.bot_difficulty = 0
	update_bot_difficulty_button_text()

func _on_ball_trail_button_pressed() -> void:
	globals.ball_trail_visible = !globals.ball_trail_visible
	update_ball_trail_button_text()

func _on_back_button_pressed() -> void:
	scene_transition_manager.transition_to_main_menu()
