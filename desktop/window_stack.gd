class_name WindowStack
extends Control


## The text to put into the OS label
@export var os_name: String = "Taiyaki"

# The OS label
@onready var os_label: Label = $Bar/MenuButton/Label


# Dictionary of windows to their buttons on the bar
var window_to_button: Dictionary[FakeWindow, TextureButton] = {}

# Reverse of the above dictionary
var button_to_window: Dictionary[TextureButton, FakeWindow] = {}

@onready var windows: HBoxContainer = $Bar/ScrollBar/Windows
@onready var window_button: TextureButton = $Bar/ScrollBar/Windows/WindowButton
@onready var label: Label = $Bar/ScrollBar/Windows/WindowButton/Label


func _ready() -> void:
	os_label.text = os_name


# Sets up a window for focus effects and on the bar
func setup_window(window: FakeWindow, window_name: String) -> void:
	window.gui_input.connect(_on_window_gui_input.bind(window))
	
	# Fix overlapping names
	var counter = 1
	var temp_name = window_name
	while has_node(temp_name):
		temp_name = window_name + " " + str(counter)
		counter += 1
	
	window.name = temp_name
	add_child(window)
	
	# Button text
	label.text = window.name.capitalize()
	var new_button: TextureButton = window_button.duplicate()
	new_button.pressed.connect(_on_window_button_pressed.bind(new_button))
	
	window_to_button[window] = new_button
	button_to_window[new_button] = window
	windows.add_child(new_button)
	new_button.visible = true


# Removes a window from the bar
func remove_window(window: FakeWindow) -> void:
	var button: TextureButton = window_to_button[window]
	button_to_window.erase(button)
	window_to_button.erase(window)
	button.queue_free()


# Move windows to the top on click
func _on_window_gui_input(event: InputEvent, window: FakeWindow) -> void:
	if not event.is_action_pressed("interact"):
		return
	
	# Move to the last window to be drawn (top-most)
	move_child(window, -1)


# Show or hide a window
func _on_window_button_pressed(button: TextureButton) -> void:
	var window: FakeWindow = button_to_window[button]
	window.visible = not window.visible
