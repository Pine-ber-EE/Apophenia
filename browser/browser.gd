class_name FakeWindow
extends Control

## Size of the window when not in full screen
@export var window_size: Vector2 = Vector2(960, 540)

# Additional bounds to prevent the window from going off the screen
const WINDOW_BOUND = Vector2(5, 5)


var last_mouse_pos = Vector2.ZERO
var dragging = false


# Move the window on drag
func _on_bar_gui_input(event: InputEvent) -> void:
	if event.is_action_released("interact"):
		last_mouse_pos = Vector2.ZERO
		dragging = false
		return
	
	if not dragging and not event.is_action("interact"):
		return
	
	dragging = true
	
	
	# Only detect dragging after the mouse starts moving
	if last_mouse_pos != Vector2.ZERO:
		var viewport: Rect2 = get_viewport_rect()
		
		# Turn off full-screen
		if size == viewport.size:
			print("Full-screened!")
			size = window_size
		
		# Move window within viewport (clamped)
		var cur_mouse_pos = get_global_mouse_position()
		var delta_mouse = cur_mouse_pos - last_mouse_pos
		last_mouse_pos = cur_mouse_pos
		
		var target_pos = position + delta_mouse
		target_pos = target_pos.clamp(Vector2.ZERO + WINDOW_BOUND, viewport.position + viewport.size - WINDOW_BOUND)
		position = target_pos
	
	
	last_mouse_pos = get_global_mouse_position()
	print(last_mouse_pos)
