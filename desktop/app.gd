class_name App
extends TextureRect

## The scene to open for this app
@export_file("*.tscn") var app_window: String = ""

## The node to parent the app's window to
@export var window_parent: Control = null


# Loops over at 2
var click_count = 0


func _on_gui_input(event: InputEvent) -> void:
	if not event.is_action_pressed("interact"):
		return
	
	click_count += 1
	if click_count < 2:
		return
	
	if not app_window:
		print("No window specified for " + name)
		return
	
	var window_packed: PackedScene = load(app_window)
	var window_scene: FakeWindow = window_packed.instantiate()
	
	if window_parent is WindowStack:
		window_parent.setup_window(window_scene, window_scene.name)
	else:
		window_parent.add_child(window_scene)
	
	_modify_window(window_scene)
	
	click_count = 0

# Placeholder function for subclasses to modify the created window
func _modify_window(window: FakeWindow) -> void:
	return


func _on_focus_exited() -> void:
	click_count = 0
