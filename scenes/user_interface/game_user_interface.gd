extends CanvasLayer
## The user interface visible during gameplay.

const pause_menu_scene := preload("res://scenes/user_interface/pause_menu.tscn")

@onready var rally_count := $%RallyCount
@onready var animation_player := $%AnimationPlayer
@onready var player_scores: Array[Label] = [$%Score1, $%Score2]
@onready var pause_menus := $%PauseMenus

func _on_pause_button_pressed() -> void:
	var pause_menu = pause_menu_scene.instantiate()
	pause_menus.add_child(pause_menu)
	get_tree().paused = true

## Plays the rally count's bounce animation, whose intensity increases with [param new_rally_count].
func bounce_rally_count(new_rally_count: int) -> void:
	# wait for rally_count.size to update before updating rally_count.pivot_offset
	await get_tree().process_frame
	rally_count.pivot_offset = rally_count.size / 2
	# update and play bounce animation
	var bounce_scale = 1.1 + 0.4 * min(new_rally_count / 40.0, 1)
	var bounce_animation = animation_player.get_animation("bounce_rally_count")
	bounce_animation.track_set_key_value(0, 1, Vector2(bounce_scale, bounce_scale))
	animation_player.play("bounce_rally_count")

## Updates the user interface to reflect a new rally count.
func update_rally_count(new_rally_count: int) -> void:
	rally_count.text = str(new_rally_count)

## Updates the user interface to reflect a new score.
func update_score(player: int, new_score: int) -> void:
	player_scores[player].text = "Score: " + str(new_score)
