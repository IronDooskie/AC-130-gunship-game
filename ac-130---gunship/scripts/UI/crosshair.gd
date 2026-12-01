extends TextureRect


func _draw() -> void:
	var center = size / 2.0
	var color = Color.GREEN

		# Top
	draw_line(center + Vector2(0, -35), center + Vector2(0, -12), color, 4)

		# Bottom
	draw_line(center + Vector2(0, 12), center + Vector2(0, 35), color, 4)

		# Left
	draw_line(center + Vector2(-35, 0), center + Vector2(-12, 0), color, 4)

		# Right
	draw_line(center + Vector2(12, 0), center + Vector2(35, 0), color, 4)

		# Center dot
	draw_circle(center, 3, color)
