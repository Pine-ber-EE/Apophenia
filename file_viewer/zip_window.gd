class_name ZipWindow
extends FakeWindow

# Emitted when the file should be decompressed
signal unzipped_file

# The expected password to open the zip
var expected_pass: String = ""

@onready var entry: LineEdit = $Entry


func update_pass(new_pass: String) -> void:
	expected_pass = new_pass


func _on_enter_button_pressed() -> void:
	if entry.text == expected_pass:
		unzipped_file.emit()
		queue_free()
