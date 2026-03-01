extends CanvasLayer
## The controls menu.

@onready var scene_transition_manager := $"/root/SceneTransitionManager"

func _on_back_button_pressed() -> void:
	scene_transition_manager.transition_to_main_menu()
