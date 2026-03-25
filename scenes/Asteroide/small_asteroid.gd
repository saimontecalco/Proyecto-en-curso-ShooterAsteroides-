extends Area2D
@export var speed = 250
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position.x -= speed * delta


func _on_area_entered(area: Area2D) -> void:
	if area.is_in_group("lacer"):
		GameManager.add_score(300)
		queue_free()


func _on_body_entered(body: Node2D) -> void:
	pass # Replace with function body.
