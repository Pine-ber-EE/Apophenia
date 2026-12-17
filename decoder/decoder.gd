class_name Decoder
extends Node

# Alphabet for the vigenere cipher
const VIGENERE_ALPHABET = "abcdefghijklmnopqrstuvwxyz"
static var vigenere_table = {}


func _ready() -> void:
	init_vigenere_table()


static func init_vigenere_table() -> void:
	for i in range(len(VIGENERE_ALPHABET)):
		vigenere_table[VIGENERE_ALPHABET[i]] = i


## Decrypts a vigenere encrypted string using the provided key
static func decrypt_vigenere(encrypted: String, key: String) -> String:
	return _vigenere_loop(encrypted, key, -1)


## Encrypts a string through vigenere using the provided key
static func encrypt_vigenere(encrypted: String, key: String) -> String:
	return _vigenere_loop(encrypted, key, 1)


## Internal vigenere loop as encryption and decryption are similar
static func _vigenere_loop(encrypted: String, key: String, key_multiplier: int) -> String:
	var decoded = ""
	
	var key_i = 0
	for i in range(len(encrypted)):
		# Decrypt, ignoring unknown characters
		var enc_char = encrypted[i]
		if enc_char.to_lower() not in vigenere_table:
			decoded += enc_char
			continue
		
		var key_char = key[key_i]
		if key_char.to_lower() not in vigenere_table:
			decoded += enc_char
			key_i += 1
			key_i %= len(key)
			continue
			
		
		var char_pos = vigenere_table[enc_char.to_lower()]
		var key_pos = vigenere_table[key_char.to_lower()]
		
		var new_pos = (char_pos + key_multiplier*key_pos) % len(VIGENERE_ALPHABET)
		var res_char = VIGENERE_ALPHABET[new_pos]
		
		# Fix uppercase results
		if enc_char == enc_char.to_upper():
			res_char = res_char.to_upper()
		
		decoded += res_char
		
		# Update key position
		key_i += 1
		key_i %= len(key)
	
	return decoded
