extends PanelContainer

func set_post(post):
	%Name.text = post["name"]
	%Handle.text = post["handle"] + ". " + post["date"]
	%Text.text = post["text"]
	%Likes.text = str(post.get("likes",0)) + " likes"
	
	if post.has("image"):
		print("yeaa")
		%Image.texture = load(post["image"])
		%Image.visible = true
