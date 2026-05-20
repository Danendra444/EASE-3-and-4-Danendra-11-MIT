extends CharacterBody2D

## Main character of the EASE Project.
## Moves left/right with A/D, jumps with W, and can double jump
## (jump once more while in the air).

@export var speed: float = 400.0
@export var jump_power: float = 620.0
@export var max_jumps: int = 2
@export var fall_death_y: float = 1000.0

var jumps_left: int = 0

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D


func _ready() -> void:
	# Add this node to the "player" group so the slime and goal can recognize it.
	add_to_group("player")


func _physics_process(delta: float) -> void:
	# While the player is on the floor, the jump count is refilled.
	# While in the air, gravity pulls the player down.
	if is_on_floor():
		jumps_left = max_jumps
	else:
		velocity += get_gravity() * delta

	# Jump (W). As long as jumps remain, the player can jump again
	# in mid-air -> this is the double jump.
	if Input.is_action_just_pressed("Up") and jumps_left > 0:
		velocity.y = -jump_power
		jumps_left -= 1

	# Move left/right (A/D). The sprite flips to match the walking direction.
	var direction := Input.get_axis("Left", "Right")
	if direction != 0.0:
		velocity.x = direction * speed
		sprite.flip_h = direction < 0.0
	else:
		velocity.x = move_toward(velocity.x, 0.0, speed)

	move_and_slide()

	# Choose the animation based on the player's current state:
	# in the air -> jump up/down, moving on the ground -> walk, otherwise -> idle.
	if not is_on_floor():
		if velocity.y < 0.0:
			sprite.play("jump_up")
		else:
			sprite.play("jump_down")
	elif direction != 0.0:
		sprite.play("walk")
	else:
		sprite.play("idle")

	# If the player falls into the pit, restart the level from the beginning.
	if global_position.y > fall_death_y:
		get_tree().reload_current_scene()
