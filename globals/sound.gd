extends AudioStreamPlayer


func _process(delta: float) -> void:
	if Input.is_action_just_pressed("interact"):
		#if $click.playing == false:
		Music.get_node("click").play()
