extends FakeWindow

@onready var input: TextEdit = $Content/Divider/Input/Entry
@onready var output: TextEdit = $Content/Divider/Output/Entry
@onready var key: TextEdit = $Content/Divider/Input/KeyEntry


# Update text
func _on_input_text_changed() -> void:
	if not key.text:
		return
	
	if not Decoder.vigenere_table:
		Decoder.init_vigenere_table()
	
	
	output.text = Decoder.encrypt_vigenere(input.text, key.text)
