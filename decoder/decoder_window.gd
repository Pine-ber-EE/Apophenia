extends FakeWindow

@onready var decrypt: Control = $Content/Divider/InputDecrypt
@onready var hash_node: Control = $Content/Divider/InputHash

@onready var input_decrypt: TextEdit = $Content/Divider/InputDecrypt/Entry
@onready var key: TextEdit = $Content/Divider/InputDecrypt/KeyEntry
@onready var input_hash: TextEdit = $Content/Divider/InputHash/Entry

@onready var output: TextEdit = $Content/Divider/Output/Entry
@onready var option: OptionButton = $Content/Option


# Update input
func _on_option_item_selected(index: int) -> void:
	if option.get_item_text(index) == "Decrypt":
		hash_node.visible = false
		decrypt.visible = true
	elif option.get_item_text(index) == "Dehash":
		decrypt.visible = false
		hash_node.visible = true


# Update text
func _on_input_decrypt_text_changed() -> void:
	if not key.text:
		return
	
	if not Decoder.vigenere_table:
		Decoder.init_vigenere_table()
	
	
	output.text = Decoder.encrypt_vigenere(input_decrypt.text, key.text)

func _on_key_entry_text_changed() -> void:
	_on_input_decrypt_text_changed()


func _on_input_hash_text_changed() -> void:
	if not Decoder.vigenere_table:
		Decoder.init_vigenere_table()
	
	output.text = FakeHash.fake_unhash(input_hash.text)
