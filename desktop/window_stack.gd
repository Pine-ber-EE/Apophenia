class_name WindowStack
extends Control


# Move windows to the top on click
func _on_window_gui_input(event: InputEvent, window: FakeWindow) -> void:
	if not event.is_action_pressed("interact"):
		return
	
	# Move to the last window to be drawn (top-most)
	move_child(window, -1)
