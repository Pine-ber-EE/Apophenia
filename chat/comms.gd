extends Node

signal connected
signal notconnected
signal message_recived(sender, text)

const secret = 11324
var comms_open = false
var my_name = "Lysander"

func tune(frequency):
	if frequency == secret:
		comms_open = true
		connected.emit()
		message_recived.emit("SYSTEM", "Communication has been established on frequency 11324")
	else:
		notconnected.emit()
func send_message(text):
	if not comms_open:
		return
	message_recived.emit(my_name, text)
