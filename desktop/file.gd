class_name File
extends App


## The actual location of the file to read
@export_file var file: String = ""


# Pass the file to the window
func _modify_window(window: FakeWindow) -> void:
	if window is TxtWindow:
		window.update_txt_file(file)
	elif window is ImgWindow:
		window.update_img_file(file)
