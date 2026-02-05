extends Area2D

@export var speed: float = 600.0

func _process(delta: float) -> void:
	var mouse_pos = get_global_mouse_position()
	var direction = (mouse_pos - global_position).normalized()
	global_position += direction * speed * delta
