extends Area3D

@export var speed: float = 100.0
@export var damage: float = 25.0

const IMPACT_SCENE = preload("res://assets/BinbunVFX_Vol2/ExplosionFX/effects/ground/vfx_ground_explosion_01.tscn")

var direction: Vector3 = Vector3.ZERO

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	area_entered.connect(_on_area_entered)

func create_impact(hit_position: Vector3) -> void:
	print("CREATING EXPLOSION AT: ", hit_position)
	var explosion = IMPACT_SCENE.instantiate()
	get_tree().current_scene.add_child(explosion)
	explosion.global_position = hit_position
	print("EXPLOSION CREATED: ", explosion)

func _physics_process(delta: float) -> void:
	if direction.length_squared() > 0.0:
		look_at(global_position + direction, Vector3.UP)
	position += direction * speed * delta

func _on_body_entered(body: Node3D) -> void:
	print("PROJECTILE HIT: ", body.name)
	create_impact(global_position)
	queue_free()

func _on_area_entered(area: Area3D) -> void:
	print("PROJECTILE HIT AREA: ", area.name)
	create_impact(global_position)
	queue_free()
