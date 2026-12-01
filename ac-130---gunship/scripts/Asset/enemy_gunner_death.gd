extends Node3D

@export var move_speed: float = 1.5
@export var walk_interval: float = 0.35

@onready var standing_model: Node3D = $enemy_gunner_stand
@onready var dead_model: Node3D = $enemy_gunner_dead
@onready var walking_a: Node3D = $WalkingA
@onready var walking_b: Node3D = $WalkingB
@onready var navigation_agent: NavigationAgent3D = $NavigationAgent3D

var destroyed: bool = false
var walking: bool = false
var walk_timer: float = 0.0
var use_walking_a: bool = true


func _ready() -> void:
	dead_model.visible = false
	walking_a.visible = false
	walking_b.visible = false
	standing_model.visible = true
	start_walking(Vector3(-8, 0, 41))

func _physics_process(delta: float) -> void:
	if destroyed or not walking:
		return

	if navigation_agent.is_navigation_finished():
		stop_walking()
		return

	var next_position = navigation_agent.get_next_path_position()
	var direction = global_position.direction_to(next_position)

	global_position += direction * move_speed * delta

	if direction.length_squared() > 0.001:
		look_at(global_position + direction, Vector3.UP)


func _process(delta: float) -> void:
	if destroyed or not walking:
		return

	walk_timer += delta

	if walk_timer >= walk_interval:
		walk_timer = 0.0
		use_walking_a = not use_walking_a

		walking_a.visible = use_walking_a
		walking_b.visible = not use_walking_a


func start_walking(destination: Vector3) -> void:
	if destroyed:
		return

	walking = true
	walk_timer = 0.0
	use_walking_a = true

	standing_model.visible = false
	walking_a.visible = true
	walking_b.visible = false

	navigation_agent.target_position = destination


func stop_walking() -> void:
	if destroyed:
		return

	walking = false
	standing_model.visible = true
	walking_a.visible = false
	walking_b.visible = false


func destroy() -> void:
	if destroyed:
		return

	destroyed = true
	walking = false

	standing_model.visible = false
	walking_a.visible = false
	walking_b.visible = false
	dead_model.visible = true

	print("TARGET DESTROYED!")
