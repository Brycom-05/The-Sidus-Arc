extends Node2D

const TRAIL_COLOR := Color("ffe5a4")

var _distance := 0.0
var _progress := 0.0

func start(from: Vector2, to: Vector2) -> void:
	top_level = true
	z_index = 99
	global_position = from
	global_rotation = (to - from).angle()
	_distance = from.distance_to(to)
	queue_redraw()

func update_progress(progress: float) -> void:
	_progress = progress
	queue_redraw()

func _draw() -> void:
	var travel := _distance * _progress
	var fade := 1.0 - smoothstep(0.70, 1.0, _progress)
	for streak in range(5):
		var offset := float(streak - 2)
		var front := travel - 20.0 - absf(offset) * 12.0
		if front <= 0.0:
			continue
		var back := maxf(0.0, front - (78.0 - absf(offset) * 14.0))
		var height := offset * 10.0
		draw_line(Vector2(back, height), Vector2(front, height), Color(TRAIL_COLOR, fade * 0.30), 8.0, true)
		draw_line(Vector2(back, height), Vector2(front, height), Color(TRAIL_COLOR, fade * 0.86), 2.5, true)
