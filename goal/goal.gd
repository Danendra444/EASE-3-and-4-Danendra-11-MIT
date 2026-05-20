extends Area2D

## End-of-level flag. Once the player touches it, switch to the next scene
## (the next level, or the win screen if this is the last level).

@export_file("*.tscn") var next_scene: String = ""


func _ready() -> void:
	body_entered.connect(_on_body_entered)


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player") and next_scene != "":
		get_tree().change_scene_to_file(next_scene)
