
extends CharacterBody2D

## Movement speed, exposed in the Inspector for easy tuning.
@export var speed: float = 100.0

## Physics tick: read input, normalize direction, set velocity, and move with slide.
func _physics_process(delta: float) -> void:
	# Read custom input actions into a 2D direction vector.
	# `get_axis` return -1, 0, or 1 for each axis.
	var input_vector: Vector2 = Vector2(
		Input.get_axis("move_left", "move_right"),
		Input.get_axis("move_up", "move_down")
	)
	
	# Normalize to avoid faster diagonal movement; zero out when no input.
	input_vector = input_vector.normalized() if input_vector.length() > 0 else Vector2.ZERO
	
	# Scale direction by speed to get velocity.
	velocity = input_vector * speed
	
	# Move using velocity; slides along walls and keeps motion smooth.
	move_and_slide()
