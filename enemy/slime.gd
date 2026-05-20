extends Area2D

## Slime enemy. Moves back and forth in place.
## If the player touches it, the level restarts from the beginning.

@export var speed: float = 70.0
@export var patrol_distance: float = 128.0

var _start_x: float
var _dir: float = 1.0


func _ready() -> void:
	_start_x = position.x
	body_entered.connect(_on_body_entered)


func _process(delta: float) -> void:
	# Slide sideways, then turn around once the patrol limit is reached.
	position.x += _dir * speed * delta
	if position.x >= _start_x + patrol_distance:
		_dir = -1.0
		$Sprite2D.flip_h = true
	elif position.x <= _start_x:
		_dir = 1.0
		$Sprite2D.flip_h = false


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		get_tree().reload_current_scene()
