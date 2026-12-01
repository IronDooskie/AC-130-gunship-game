extends Area3D

@export var speed: float = 100.0
@export var damage: float = 25.0
@export var blast_radius: float = 5.0


const IMPACT_SCENE = preload(
	"res://assets/BinbunVFX_Vol2/ExplosionFX/effects/ground/vfx_ground_explosion_01_bakcup.tscn"
)

var direction: Vector3 = Vector3.ZERO


func _physics_process(delta: float) -> void:
	if direction.length_squared() == 0.0:
		return

	look_at(global_position + direction, Vector3.UP)

	var movement = direction.normalized() * speed * delta
	var next_position = global_position + movement

	# Check the entire movement path for collisions.
	var space_state = get_world_3d().direct_space_state
	var query = PhysicsRayQueryParameters3D.create(
		global_position,
		next_position
	)

	query.collision_mask = collision_mask
	query.collide_with_areas = true
	query.collide_with_bodies = true
	query.exclude = [get_rid()]

	var result = space_state.intersect_ray(query)

	if not result.is_empty():
		global_position = result.position

		apply_blast_damage(result.position)

		create_impact(result.position)
		queue_free()
		return

	global_position = next_position


func create_impact(hit_position: Vector3) -> void:
	print("PROJECTILE IMPACT: ", hit_position)

	var explosion = IMPACT_SCENE.instantiate()
	get_tree().current_scene.add_child(explosion)
	explosion.global_position = hit_position


func _on_body_entered(body: Node3D) -> void:
	pass


func _on_area_entered(area: Area3D) -> void:
	pass

func apply_blast_damage(blast_position: Vector3) -> void:
	var space_state = get_world_3d().direct_space_state

	var query = PhysicsShapeQueryParameters3D.new()
	var sphere = SphereShape3D.new()
	sphere.radius = blast_radius

	query.shape = sphere
	query.transform = Transform3D(Basis.IDENTITY, blast_position)
	query.collision_mask = collision_mask
	query.collide_with_bodies = true
	query.collide_with_areas = false
	query.exclude = [get_rid()]

	var results = space_state.intersect_shape(query, 64)

	for result in results:
		var hit_object = result.collider
		var target = hit_object

		# Walk up the scene tree to find a destructible object.
		while target and not target.has_method("destroy"):
			target = target.get_parent()

		if target and target.has_method("destroy"):
			target.destroy()
