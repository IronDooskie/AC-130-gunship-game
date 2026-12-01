
extends Node3D

const PROJECTILE_SCENE = preload("res://scenes/weapons/Projectile.tscn")

@export var aim_sensitivity: float = 0.002
@onready var aim_interface = $HUD/AimInterface

@onready var targeting_camera: Camera3D = $OribitController/TargetingCamera
@onready var hud = $HUD
@onready var crosshair: Control = $HUD/AimInterface/Crosshair


func _ready() -> void:
	print("AC-130 simulator initialized!")

	targeting_camera.current = true
	hud.fire_requested.connect(_on_fire_requested)
	aim_interface.aim_moved.connect(_on_aim_moved)


func _on_fire_requested() -> void:
	var screen_position = crosshair.global_position + crosshair.size / 2.0

	var ray_origin = targeting_camera.project_ray_origin(screen_position)
	var ray_direction = targeting_camera.project_ray_normal(screen_position)
	
	var projectile = PROJECTILE_SCENE.instantiate()
	
	add_child(projectile)
	
	projectile.global_position = ray_origin
	projectile.direction = ray_direction
	
	print("25MM CANNON FIRED!")

func _on_aim_moved(delta: Vector2) -> void:

	var camera_rotation = targeting_camera.rotation

	# Horizontal aiming
	camera_rotation.y -= delta.x * aim_sensitivity

	# Vertical aiming
	camera_rotation.x -= delta.y * aim_sensitivity

	# Prevent camera from looking too far up or down
	camera_rotation.x = clampf(
		camera_rotation.x,
		deg_to_rad(-80),
		deg_to_rad(-20)
	)

	targeting_camera.rotation = camera_rotation
