extends CanvasLayer

signal fire_requested

@onready var fire_button: Button = $FireButton


func _ready() -> void:
	fire_button.pressed.connect(_on_fire_pressed)

func _unhandled_key_input(event: InputEvent) -> void:
	if event is InputEventKey:
		if event.keycode == KEY_SPACE and event.pressed and not event.echo:
			fire_button.emit_signal("pressed")

func _on_fire_pressed() -> void:
	print("FIRE BUTTON PRESSED!")
	fire_requested.emit()
