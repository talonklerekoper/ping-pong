extends CanvasLayer
## The main menu. Instantiated when the app is launched.

@onready var scene_transition_manager := $"/root/SceneTransitionManager"

func _on_play_button_pressed() -> void:
	scene_transition_manager.transition_to_game()

func _on_options_button_pressed() -> void:
	scene_transition_manager.transition_to_options_menu()

func _on_controls_button_pressed() -> void:
	scene_transition_manager.transition_to_controls_menu()

func _on_quit_button_pressed() -> void:
	get_tree().quit(0)
