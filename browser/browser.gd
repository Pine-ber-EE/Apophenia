class_name FakeWindow
extends Control

## Size of the window when not in full screen
@export var window_size: Vector2 = Vector2(960, 540)


# Move the window on drag
func _on_bar_gui_input(event: InputEvent) -> void:
	if not event.is_action_pressed("interact"):
		return
	
	if size == get_viewport_rect().size:
		print("Full-screened!")
