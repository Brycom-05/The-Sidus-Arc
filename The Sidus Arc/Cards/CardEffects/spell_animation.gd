class_name SpellAnimation extends Node2D

## Visual-only projectile and impact animation used by player attack cards.
enum Kind { NONE, FIREBALL, MANA, ICE, WIND }

const FLIGHT_SPEED := 1450.0
const BURST_DURATION := 0.26
const EMBER := Color("ee451d")
const FLAME := Color("ff931f")
const CORE := Color("fff3ae")
const MANA := Color("bd78ff")
const ICE := Color("73dcff")
const WIND := Color("d0ffe8")

var _kind: int
var _progress := 0.0
var _bursting := false

func _init(kind: int) -> void:
	_kind = kind

func _ready() -> void:
	top_level = true
	z_index = 100

func fly(start: Vector2, impact: Vector2) -> void:
	global_position = start
	global_rotation = (impact - start).angle()
	var duration := clampf(start.distance_to(impact) / FLIGHT_SPEED, 0.20, 0.46)
	var tween := create_tween()
	tween.tween_method(_advance_projectile.bind(start, impact), 0.0, 1.0, duration)
	await tween.finished

func burst() -> void:
	_bursting = true
	_set_progress(0.0)
	var tween := create_tween().set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_QUAD)
	tween.tween_method(_set_progress, 0.0, 1.0, BURST_DURATION)
	await tween.finished

func _advance_projectile(progress: float, start: Vector2, impact: Vector2) -> void:
	global_position = start.lerp(impact, progress)
	_set_progress(progress)

func _set_progress(progress: float) -> void:
	_progress = progress
	queue_redraw()

func _draw() -> void:
	match _kind:
		Kind.FIREBALL:
			if _bursting:
				_draw_fire_burst()
			else:
				_draw_fireball()
		Kind.MANA:
			_draw_mana()
		Kind.ICE:
			_draw_ice()
		Kind.WIND:
			_draw_wind()

func _draw_fireball() -> void:
	var tail_length := lerpf(29.0, 58.0, minf(_progress * 4.0, 1.0))
	var flicker := sin(_progress * TAU * 3.0) * 3.0
	draw_colored_polygon(PackedVector2Array([
		Vector2(2, -12), Vector2(-20, -9), Vector2(-tail_length, flicker),
		Vector2(-25, 6), Vector2(2, 12),
	]), EMBER)
	draw_colored_polygon(PackedVector2Array([
		Vector2(4, -8), Vector2(-15, -6), Vector2(-tail_length * 0.76, -flicker),
		Vector2(-17, 5), Vector2(4, 8),
	]), FLAME)
	draw_circle(Vector2.ZERO, 18.0, Color(FLAME, 0.24), true, -1.0, true)
	draw_circle(Vector2.ZERO, 12.0, FLAME, true, -1.0, true)
	draw_circle(Vector2(3, -1), 7.0, CORE, true, -1.0, true)
	for spark in range(4):
		var drift := fposmod(_progress * 2.0 + spark * 0.25, 1.0)
		var offset := Vector2(-14.0 - drift * tail_length, sin(spark * 2.4) * drift * 17.0)
		draw_circle(offset, 3.0 - drift * 2.0, Color(FLAME, 1.0 - drift), true, -1.0, true)

func _draw_fire_burst() -> void:
	var fade := 1.0 - _progress
	var radius := lerpf(10.0, 42.0, _progress)
	draw_circle(Vector2.ZERO, radius, Color(EMBER, fade * 0.42), true, -1.0, true)
	draw_arc(Vector2.ZERO, radius, 0.0, TAU, 48, Color(FLAME, fade), 3.0, true)
	draw_circle(Vector2.ZERO, 16.0 + _progress * 9.0, Color(CORE, fade * fade), true, -1.0, true)
	for spark in range(10):
		var direction := Vector2.from_angle(spark * TAU / 10.0)
		var distance_from_center := radius + (spark % 3) * 5.0
		var tip := direction * distance_from_center
		draw_line(tip - direction * 8.0, tip, Color(CORE, fade), 2.5, true)

func _draw_mana() -> void:
	if _bursting:
		var fade := 1.0 - _progress
		var radius := lerpf(10.0, 38.0, _progress)
		draw_circle(Vector2.ZERO, radius, Color(MANA, fade * 0.28), true, -1.0, true)
		draw_arc(Vector2.ZERO, radius, 0.0, TAU, 40, Color(MANA, fade), 3.0, true)
		for spark in range(6):
			var point := Vector2.from_angle(spark * TAU / 6.0 + _progress) * radius
			draw_circle(point, 4.0 * fade, Color(Color.WHITE, fade), true, -1.0, true)
		return
	var pulse := 13.0 + sin(_progress * TAU * 2.0) * 3.0
	for mote in range(4):
		var offset := Vector2(-15.0 - mote * 10.0, sin(_progress * TAU * 2.0 - mote) * 7.0)
		draw_circle(offset, 6.0 - mote, Color(MANA, 1.0 - mote * 0.17), true, -1.0, true)
	draw_circle(Vector2.ZERO, pulse + 7.0, Color(MANA, 0.34), true, -1.0, true)
	draw_circle(Vector2.ZERO, pulse, MANA, true, -1.0, true)
	draw_circle(Vector2(2, -2), pulse * 0.54, Color.WHITE, true, -1.0, true)

func _draw_ice() -> void:
	if _bursting:
		var fade := 1.0 - _progress
		if fade <= 0.0:
			return
		var radius := lerpf(5.0, 46.0, _progress)
		draw_circle(Vector2.ZERO, radius * 0.8, Color(ICE, fade * 0.32), true, -1.0, true)
		for shard in range(8):
			var direction := Vector2.from_angle(shard * TAU / 8.0)
			var tip := direction * (radius + 15.0)
			var base := direction * radius
			var edge := direction.orthogonal() * (5.0 * fade)
			draw_colored_polygon(PackedVector2Array([tip, base + edge, base - edge]), Color(ICE, fade))
		return
	draw_line(Vector2(-54, 2), Vector2(-4, 2), Color(ICE, 0.4), 5.0, true)
	draw_line(Vector2(-43, -9), Vector2(0, -6), Color(ICE, 0.6), 3.0, true)
	draw_colored_polygon(PackedVector2Array([
		Vector2(24, 0), Vector2(-5, -13), Vector2(-19, 1), Vector2(-4, 11),
	]), ICE)
	draw_colored_polygon(PackedVector2Array([
		Vector2(24, 0), Vector2(-5, -13), Vector2(-6, -1),
	]), Color.WHITE)

func _draw_wind() -> void:
	for stream in range(3):
		var angle := (stream - 1) * 0.56 + sin(_progress * TAU + stream) * 0.18
		var radius := 17.0 + stream * 9.0
		var fade := 1.0
		var center := Vector2(-stream * 12.0, 0)
		if _bursting:
			angle += _progress * 1.4
			radius += _progress * 44.0
			fade = 1.0 - _progress
			center = Vector2.ZERO
		draw_arc(center, radius, angle - 0.78, angle + 0.78, 24, Color(WIND, fade * 0.38), 8.0, true)
		draw_arc(center, radius, angle - 0.70, angle + 0.70, 24, Color(WIND, fade), 3.0, true)
