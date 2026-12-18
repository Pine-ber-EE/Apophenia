class_name TxtWindow
extends FakeWindow

# The path to a txt file to read
var txt_filename: String = ""

@onready var contents: TextEdit = $Scroll/Contents
@onready var title: Label = $Bar/Title


func _ready() -> void:
	if txt_filename:
		update_txt_file()


func update_txt_file(new_filename: String = "") -> void:
	if new_filename:
		txt_filename = new_filename
	
	var file = FileAccess.open(txt_filename, FileAccess.READ)
	contents.text = file.get_as_text()
	file.close()
	
	title.text = new_filename.get_file()
