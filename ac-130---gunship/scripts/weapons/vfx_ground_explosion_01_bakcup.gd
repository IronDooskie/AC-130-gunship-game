extends Node3D

func _ready() -> void:
	var particle_names = [
		"Core",
		"Smoke",
		"Rings",
		"Impact1",
		"Impact2",
		"Shrapnel",
		"Bits"
	]

	for particle_name in particle_names:
		var particles = get_node_or_null(particle_name) as GPUParticles3D

		if particles:
			particles.emitting = true
			particles.restart()

	await get_tree().create_timer(3.0).timeout
	queue_free()
