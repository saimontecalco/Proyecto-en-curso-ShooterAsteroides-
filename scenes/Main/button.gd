extends Button

func _ready():
	visible = false
	await get_tree().process_frame
	get_node("/root/Main/nodoplayer").jugador_muerto.connect(_on_jugador_muerto)

func _on_jugador_muerto():
	visible = true

func _on_pressed() -> void:
	GameManager.reset_score()
	get_tree().reload_current_scene()
