
extends Control

signal aim_moved(delta: Vector2)

@onready var crosshair: Control = $Crosshair


func _ready() -> void:
	# Keep crosshair in the exact center.
	var screen_size = get_viewport_rect().size
	crosshair.position = (screen_size - crosshair.size) / 2.0


func _unhandled_input(event: InputEvent) -> void:

	# Capture mouse when clicking the game.
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

	# Mouse movement controls camera aim.
	elif event is InputEventMouseMotion:
		if Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
			aim_moved.emit(event.relative)

	# Touchscreen movement controls camera aim.
	elif event is InputEventScreenDrag:
		aim_moved.emit(event.relative)

	# Escape releases the mouse.
	elif event is InputEventKey:
		if event.keycode == KEY_ESCAPE and event.pressed:
			Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
