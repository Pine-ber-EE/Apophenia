extends Node

#other script signals
signal connected
signal notconnected
signal message_recived(sender, text)
signal room_code_ready(code)
signal join_error(text)

#online multiplayer setup (do I have any clue how it works? NO!)
const AtyhaMultiplayer = preload("res://addons/atyha/atyha_multiplayer.gd")
const app_id = "apophenia-7c1e94b2d05a3f68"
var net= AtyhaMultiplayer.new()

#game stuff
const secret = 11324
var comms_open = false
var my_name = "heyhowdidyouseethis"
var is_lys = true
var history = []

func _ready():
	add_child(net)
	net.room_opened.connect(_on_room_opened)
	net.join_failed.connect(_on_join_failed)
	net.log_line.connect(print)

#networking shenenegains
func host_game():
	my_name = "Alethea"
	is_lys = false
	net.host_game(app_id, {"max_players":2, "protocol":"1"})
	
func join_game(code):
	my_name = "Lysander"
	is_lys = true
	net.join_game(app_id, code, {"protocol":"1"})

func _on_room_opened(code):
	room_code_ready.emit(code)
	
func _on_join_failed(error, reason):
	join_error.emit(error + ", " + reason)

#stuff stuff
func tune(frequency):
	if frequency == secret:
		open_comms.rpc()
	else:
		notconnected.emit()
func send_message(text):
	if comms_open:
		show_message.rpc(my_name, text)

#more stuff but networking
@rpc("any_peer", "call_local", "reliable")
func open_comms():
	comms_open = true
	connected.emit()
	comms_open = true
	show_message("SYSTEM", "Communication has been established on frequency 11324")

@rpc("any_peer", "call_local", "reliable")
func show_message(sender, text):
	Music.get_node("message").play()
	history.append([sender, text])
	message_recived.emit(sender, text)
	
func leave():
	net.close()
	comms_open = false
	history.clear()
	
