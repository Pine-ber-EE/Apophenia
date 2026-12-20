extends FakeWindow

#radio or not
@onready var radio = $Content/Radio
@onready var dial = $Content/Radio/Dial
@onready var status = $Content/Status
@onready var messages = $Content/Messages
@onready var input = $Content/InputRow/Input
@onready var send_button = $Content/InputRow/Send

func _ready():
	radio.visible = Comms.is_lys
	Comms.connected.connect(_on_comms_connected)
	Comms.notconnected.connect(_on_comms_notconnected)
	Comms.message_recived.connect(_on_message_recived)
	set_chat_enabled(Comms.comms_open)
	
	if Comms.comms_open:
		status.text = "Connected"
	for line in Comms.history:
		_on_message_recived(line[0], line[1])
	
func _on_tune_pressed():
	Comms.tune(int(dial.value))
func _on_send_pressed():
	var text = input.text.strip_edges()
	if text == "":
		return
	Comms.send_message(text)
	input.text = ""

func _on_input_text_submitted(_text):
	_on_send_pressed()

func _on_comms_connected():
	status.text = "Connected"
	set_chat_enabled(true)

func _on_comms_notconnected():
	status.text = "...its...so..static...."

func _on_message_recived(sender, text):
	if text == "FDGFD*&^*&^SSD":
		FinalSolve.solved = true
	
	messages.append_text("[b]" + sender + ":[/b] " + text + "\n")

func set_chat_enabled(on):
	input.editable = on
	send_button.disabled = not on
