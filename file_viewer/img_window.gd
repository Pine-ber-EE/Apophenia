class_name ImgWindow
extends FakeWindow

# The path to a txt file to read
var img_filename: String = ""

@onready var image: TextureRect = $Scroll/Image
@onready var title: Label = $Bar/Title


func _ready() -> void:
	if img_filename:
		update_img_file()


func update_img_file(new_filename: String = "") -> void:
	if new_filename:
		img_filename = new_filename
	
	image.texture = ImageTexture.create_from_image(Image.load_from_file(img_filename))
	
	var uid = ResourceUID.text_to_id(img_filename)
	var path = ResourceUID.get_id_path(uid)
	
	title.text = path.get_file()
