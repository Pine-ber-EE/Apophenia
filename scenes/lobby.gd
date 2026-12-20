extends CanvasLayer
var room_code = ""

func _ready():
	visible = false
	
	%createbutton.pressed.connect(_on_create_pressed)
	%joinbutton.pressed.connect(_on_join_button)
	
	%createbutton.mouse_entered.connect(func(): %highlight1.visible=true)
	%createbutton.mouse_exited.connect(func(): %highlight1.visible=false)
	%joinbutton.mouse_entered.connect(func(): %highlight2.visible=true)
	%joinbutton.mouse_exited.connect(func(): %highlight2.visible=false)
	
	%joinconfirm.pressed.connect(_on_join_confirm_pressed)
	%codeinput.text_submitted.connect(func(_t): _on_join_confirm_pressed())
	%exitbutton.pressed.connect(_on_exit_pressed)
	%copybutton.pressed.connect(_on_copy_pressed)

	Comms.room_code_ready.connect(_on_room_code_ready)
	Comms.join_error.connect(_on_join_error)
	multiplayer.peer_connected.connect(start_game)

func _on_create_pressed():
	open_popup(false)
	%textbox.text = "Opening room..."
	Comms.host_game()
	
func _on_join_button():
	open_popup(true)
	%textbox.text="Enter code:"
	%codeinput.text = ""
	%codeinput.grab_focus()

func _on_room_code_ready(code):
	room_code = code
	%textbox.text="Code: " + code

func _on_join_confirm_pressed():
	var code = %codeinput.text.strip_edges()
	if code == "":
		%textbox.text = "Type a code first"
		return
	%textbox.text = "Joining..."
	%joinconfirm.disabled = true
	Comms.join_game(code)
	
func _on_join_error(text):
	%textbox.text = "Couldnt join, error: " + text
	%joinconfirm.disabled = false
	
func open_popup(joining):
	visible = true
	%codeinput.visible = joining
	%joinconfirm.visible = joining
	%joinconfirm.disabled = false
	%highlight1.visible = false
	%highlight2.visible = false
	%copybutton.visible = not joining
	
func _on_exit_pressed():
	Comms.leave()
	visible = false
	
func start_game(_id):
	Music.get_node("start").play()
	if multiplayer.is_server():
		get_tree().change_scene_to_file("res://scenes/player_1.tscn")
	else:
		get_tree().change_scene_to_file("res://scenes/player_2.tscn")
func _on_copy_pressed():
	DisplayServer.clipboard_set(room_code)
	%textbox.text = "Code: " + room_code + "\n(Copied!)"
