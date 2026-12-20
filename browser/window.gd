class_name FakeWindow
extends Control

## Default size of the window when not in full screen
@export var window_size: Vector2 = Vector2(960, 540)

## Default position of the window when not in full screen
@export var window_pos: Vector2 = Vector2(0, 0)

## Minimum size of the window
@export var min_window_size: Vector2 = Vector2(200, 200)

## Whether the window can be resized by the user
@export var resizable: bool = true

# Additional bounds to prevent the window from going off the screen
const WINDOW_BOUND = Vector2(5, 5)


var last_mouse_pos = Vector2.ZERO
var dragging = false

var resizing = false
var resizing_top_left = false
var resizing_bottom_right = false
var resizing_dir = Vector2.ZERO


@onready var border: ColorRect = $Border


func _gui_input(_event: InputEvent) -> void:
	_update_cursor()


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
		target_pos = target_pos.clamp(Vector2(-size.x, 0) + WINDOW_BOUND, viewport.position + viewport.size - WINDOW_BOUND)
		position = target_pos
	
	
	last_mouse_pos = get_global_mouse_position()


# Handle window resizing from the edges
func _on_border_gui_input(event: InputEvent) -> void:
	if not resizable:
		return
	
	var viewport: Rect2 = get_viewport_rect()
	
	# Skip full-screen
	if size == viewport.size:
		return
	
	if event.is_action_released("interact"):
		resizing = false
		resizing_top_left = false
		resizing_bottom_right = false
		last_mouse_pos = Vector2.ZERO
		return
	
	if not resizing and not event.is_action("interact"):
		return
	
	# Only handle resizing if it's near the edge of the window
	if not resizing:
		var local_mouse_pos = get_local_mouse_position()
		
		# Top left
		if abs(local_mouse_pos.x) <= WINDOW_BOUND.x:
			resizing = true
			resizing_top_left = true
			resizing_dir = Vector2(-1, 0)
		elif abs(local_mouse_pos.y) <= WINDOW_BOUND.y:
			resizing = true
			resizing_top_left = true
			resizing_dir = Vector2(0, -1)
		
		# Bottom right
		if abs(size.x - local_mouse_pos.x) <= WINDOW_BOUND.x:
			resizing = true
			resizing_bottom_right = true
			resizing_dir = Vector2(1, 0)
		elif abs(size.y - local_mouse_pos.y) <= WINDOW_BOUND.y:
			resizing = true
			resizing_bottom_right = true
			resizing_dir = Vector2(0, 1)
		
		if not resizing:
			return
	
	# Handle drag inputs
	var cur_mouse_pos = get_global_mouse_position()
	if last_mouse_pos == Vector2.ZERO:
		last_mouse_pos = cur_mouse_pos
		return
	
	
	# Clamp in one direction
	var delta_mouse = (cur_mouse_pos - last_mouse_pos) * resizing_dir
	last_mouse_pos = cur_mouse_pos
	
	# Clamp to edges and reposition as needed
	var target_size = size + delta_mouse
	
	if resizing_top_left:
		target_size = target_size.clamp(min_window_size, size + position)
		
		# Prevent the window from being resized off of the screen
		if position.x - (target_size - size).x > viewport.size.x - WINDOW_BOUND.x:
			target_size.x = (position.x + size.x) - (viewport.size.x - WINDOW_BOUND.x)
		
		position -= (target_size - size)
	elif resizing_bottom_right:
		target_size = target_size.clamp(min_window_size, viewport.size - position)
		
		# Prevent the window from being resized off of the screen
		if position.x + target_size.x < WINDOW_BOUND.x:
			target_size.x = -position.x + WINDOW_BOUND.x
	
	size = target_size


# Either set this window to be full-screen or make it windowed
func _on_full_screen_pressed() -> void:
	var viewport: Rect2 = get_viewport_rect()
	
	if size == viewport.size:
		# Windowed
		size = window_size
		position = window_pos
	else:
		# Save size and position
		window_size = size
		window_pos = position
		
		# Full-screen
		position = Vector2(0, 0)
		size = viewport.size


# Close this window
func _on_close_pressed() -> void:
	visible = false
	
	# Call WindowStack clean up functions
	var parent = get_parent()
	if parent is WindowStack:
		parent.remove_window(self)
	
	queue_free()


func _update_cursor() -> void:
	# Update cursor to show resizing icon
	if resizing or not resizable:
		return
	
	var local_mouse_pos = get_local_mouse_position()
	if abs(local_mouse_pos.x) <= WINDOW_BOUND.x or abs(size.x - local_mouse_pos.x) <= WINDOW_BOUND.x:
		# Horizontal
		border.mouse_default_cursor_shape = Control.CURSOR_HSIZE
	elif abs(local_mouse_pos.y) <= WINDOW_BOUND.x or abs(size.y - local_mouse_pos.y) <= WINDOW_BOUND.y:
		# Vertical
		border.mouse_default_cursor_shape = Control.CURSOR_VSIZE
	else:
		# Reset cursor
		border.mouse_default_cursor_shape = Control.CURSOR_ARROW
