extends Node3D


@export var orbit_speed: float = 5.0

func _process(delta: float) -> void:
	rotate_y(deg_to_rad(orbit_speed) * delta)
