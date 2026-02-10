extends CharacterBody2D





func _physics_process(delta: float) -> void:
	# Add the gravity.
	look_at(get_global_mouse_position())
	rotation_degrees = clamp(rotation_degrees,180,360)
	if rotation_degrees < 270:
		scale.y = -1
	else:
		scale.y = 1
