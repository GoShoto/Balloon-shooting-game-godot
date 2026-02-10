extends CharacterBody2D


const SPEED = 400.0



func _physics_process(delta: float) -> void:
	# Add the gravity.
	position += SPEED * delta * transform.x
