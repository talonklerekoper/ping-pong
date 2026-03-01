extends CanvasLayer
## The pause menu. Displayed in front of the game user interface.[br]

## Exit the pause menu and resume the game.
func continue_():
	get_tree().paused = false
	queue_free()

func _on_continue_button_pressed():
	$AnimationPlayer.play("exit")

func _on_exit_button_pressed():
	$"/root/SceneTransitionManager".transition_to_main_menu()
