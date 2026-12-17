extends FakeWindow

@onready var input: TextEdit = $Content/Divider/Input/Entry
@onready var output: TextEdit = $Content/Divider/Output/Entry


# Update text
func _on_input_text_changed() -> void:
	output.text = input.text
