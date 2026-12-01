
extends Node3D

@onready var sparks: Node3D = $"."

func _ready() -> void:
	#Start the sparks
	sparks.restart()
	#Start Explosion
	print("EXPLOSION SCRIPT STARTED!")
	scale = Vector3(0.1, 0.1, 0.1)
	var tween = create_tween()
	tween.tween_property(
		self,
		"scale",
		Vector3(3.0, 3.0, 3.0),
		0.35
	).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
	tween.tween_callback(queue_free)
