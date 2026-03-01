extends CanvasLayer
## A popup menu that counts down for 3 seconds and then disappears.

@warning_ignore("unused_signal")
## Emitted when the menu disappears (3 seconds after it was created).
signal timeout

## Intended to be called immediately after instantiation.[br]
## Sets the menu's title text to [param title_text].
func initialize(title_text: String) -> void:
	var panel_container = $%PanelContainer
	var title = $%Title
	title.text = title_text
	# wait for panel_container.size to update before updating panel_container.pivot_offset
	await get_tree().process_frame
	panel_container.pivot_offset = panel_container.size / 2
