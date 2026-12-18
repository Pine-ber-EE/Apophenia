extends App


## The compressed files
@export var files: Array[File] = []

## The expected password to decompress the files
@export var password: String = ""


# Pass the password to the window
func _modify_window(window: FakeWindow) -> void:
	if window is ZipWindow:
		window.update_pass(password)
		window.unzipped_file.connect(_on_unzipped_file)


# Remove files
func _on_unzipped_file():
	for file in files:
		file.visible = true
	
	queue_free()
