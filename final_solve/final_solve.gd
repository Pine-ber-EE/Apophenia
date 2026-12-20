class_name FinalSolve
extends FakeWindow

# Correct data
const word = "reabsorbing the nation of Ailos"

# Whether the puzzle was solved
static var solved = false


@onready var entry: TextEdit = $Content/Report/Entry

@onready var success_label: Label = $Content/SuccessLabel
@onready var fail_label: Label = $Content/FailLabel


func _check(entry: TextEdit, word: String) -> bool:
	return entry.text.to_lower() == word.to_lower()


func _on_enter_button_pressed() -> void:
	if not _check(entry, word):
		success_label.visible = false
		fail_label.visible = true
		
		entry.text = ""
	else:
		success_label.visible = true
		fail_label.visible = false
		
		entry.editable = false
		solved = true
