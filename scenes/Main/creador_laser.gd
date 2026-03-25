extends Marker2D

@export var laser_asteroid: PackedScene

func create_laser():
	var laser = laser_asteroid.instantiate()   
	laser.global_position = $"creador laser".global_position 
	add_sibling(laser)
