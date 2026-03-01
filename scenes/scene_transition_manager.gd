extends Node
## An autoload node for transitioning between scenes.

const scene_transition_scene := preload("res://scenes/user_interface/scene_transition.tscn")
const main_menu_scene := preload("res://scenes/user_interface/main_menu.tscn")
const options_menu_scene := preload("res://scenes/user_interface/options_menu.tscn")
const controls_menu_scene := preload("res://scenes/user_interface/controls_menu.tscn")
const game_scene := preload("res://scenes/game.tscn")


## Transitions to [param scene].
func transition_to_scene(scene: PackedScene) -> void:
	var buttons = get_tree().get_nodes_in_group("buttons")
	for button in buttons:
		button.disabled = true
	var transition = scene_transition_scene.instantiate()
	add_child(transition)
	await transition.screen_covered
	get_tree().paused = false
	get_tree().change_scene_to_packed(scene)

## Transitions to the main menu.
func transition_to_main_menu() -> void:
	transition_to_scene(main_menu_scene)

## Transitions to the options menu.
func transition_to_options_menu() -> void:
	transition_to_scene(options_menu_scene)

## Transitions to the controls menu.
func transition_to_controls_menu() -> void:
	transition_to_scene(controls_menu_scene)

## Transitions to the game.
func transition_to_game() -> void:
	transition_to_scene(game_scene)
