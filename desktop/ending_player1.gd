extends Control


@export var first_animation: String = "start_ending"
@export var animation_order: Dictionary[String, String] = {
	"start_ending": "error_set_1",
	"error_set_1": "ending_middle",
	"ending_middle": "ending_end",
}

@export var animation_player: AnimationPlayer


func _process(_delta: float) -> void:
	if not FinalSolve.solved:
		return
	
	FinalSolve.solved = false
	visible = true
	play_ending()


func play_ending() -> void:
	animation_player.play(first_animation)


func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	if not anim_name in animation_order:
		return
	
	var next_anim = animation_order[anim_name]
	animation_player.play(next_anim)
