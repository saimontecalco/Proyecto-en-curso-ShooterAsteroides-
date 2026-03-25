extends Marker2D

@export var asteroides: Array[PackedScene]

@export var min_y: float = 84
@export var max_y: float = 543

func add_asteroid():
	var random_asteroide_scene = asteroides.pick_random()
	var asteroide = random_asteroide_scene.instantiate()
	var random_y = randf_range(min_y, max_y)
	add_child(asteroide)
	asteroide.global_position = Vector2(global_position.x, random_y)

func _on_timer_timeout() -> void:
	add_asteroid()
