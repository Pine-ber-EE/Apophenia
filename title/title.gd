extends Node2D

var mx = 0
var my = 1

func _ready() -> void:
	#add in manual positions if time allows otherwise it's probably fine it just looks messy
	pass

func _process(delta: float) -> void:
	mx = get_global_mouse_position().x
	my = get_global_mouse_position().y
	position.x = 25*dist_calc(mx)
	position.y = 25*dist_calc(my)
	
	print(position.x)

func dist_calc(num: float):
	return 2/(1+exp(-0.01*num))-1	
