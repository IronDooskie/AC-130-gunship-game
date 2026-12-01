extends Node3D

@onready var truck_model: Node3D = $pickup_truck
@onready var wreck_model: Node3D = $pickup_wreck

var destroyed: bool = false


func destroy() -> void:
	if destroyed:
		return

	destroyed = true

	truck_model.visible = false
	wreck_model.visible = true

	print("PICKUP TRUCK DESTROYED!")
