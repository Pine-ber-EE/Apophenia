class_name FakeHash
extends Node

# Key to use when hasing
const KEY = "sample_key"

# Valid alphabet
const ALPHABET = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789,.?! _"


## "Unhashes" a string by using a default key
static func fake_unhash(encrypted: String) -> String:
	var res: String = Decoder.decrypt_vigenere(encrypted, KEY)
	res = _atbash_convert(res)
	
	return res


## "Hashes" a string by using a default key
static func fake_hash(decrypted: String) -> String:
	var res: String = _atbash_convert(decrypted)
	res = Decoder.encrypt_vigenere(res, KEY)
	
	return res


# Uses a swapped alphabet to encode the text
static func _atbash_convert(data: String) -> String:
	var res: String = ""
	for c in data:
		if c not in ALPHABET:
			res += c
			continue
		
		# Swap
		var c_index = ALPHABET.find(c)
		res += ALPHABET[len(ALPHABET)-1 - c_index]
	
	return res
