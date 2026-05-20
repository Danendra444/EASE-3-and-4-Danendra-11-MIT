extends Node2D

## Win screen. Shown after Level 3 is completed.
## Press R to play again from Level 1.

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("restart"):
		get_tree().change_scene_to_file("res://levels/level_1.tscn")
