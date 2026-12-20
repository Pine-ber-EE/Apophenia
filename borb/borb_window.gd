extends FakeWindow

const POST_SCENE = preload("res://borb/borb_posts.tscn")

func _ready():
	for post in BorbPosts.POSTS:
		var post_node = POST_SCENE.instantiate()
		%Feed.add_child(post_node)
		post_node.set_post(post)
