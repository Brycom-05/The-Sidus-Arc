class_name WardCrystal extends MapCharacter

const CRYSTAL_HP := 3.0
const CRYSTAL_FILL := Color(0.20, 0.86, 1.0, 1.0)
const CRYSTAL_EDGE := Color(0.72, 0.98, 1.0, 1.0)
const WARD_SPRITE_SIZE := 57.6

func _init(sprite_texture: Texture2D = null, flip_h: bool = false, sprite_offset: Vector2 = Vector2.ZERO) -> void:
	super()
	team = Team.ENEMY
	max_hp = CRYSTAL_HP
	hp = max_hp
	scale = Vector2.ONE * 0.9
	if sprite_texture != null:
		var sprite_size := sprite_texture.get_size()
		scale = Vector2.ONE * (WARD_SPRITE_SIZE / maxf(sprite_size.x, sprite_size.y))
		print(scale)
		_add_static_sprite(sprite_texture, sprite_offset, flip_h)
	name = "Ward Crystal"

func _draw() -> void:
	super._draw()
	if animated_sprite != null:
		return
	var crystal := PackedVector2Array([
		Vector2(0, -30), Vector2(17, -8), Vector2(12, 22),
		Vector2(0, 30), Vector2(-12, 22), Vector2(-17, -8)
	])
	draw_colored_polygon(crystal, CRYSTAL_FILL)
	var outline := crystal.duplicate()
	outline.append(outline[0])
	draw_polyline(outline, CRYSTAL_EDGE, 2.5, true)
	var facet := PackedVector2Array([
		Vector2(0, -30), Vector2(0, 30), Vector2(-12, 22), Vector2(-17, -8)
	])
	draw_colored_polygon(facet, Color(0.06, 0.48, 0.72, 0.65))
	draw_line(Vector2(0, -30), Vector2(0, 30), CRYSTAL_EDGE, 1.5, true)

func get_health_bar_color() -> Color:
	return CRYSTAL_FILL

func get_health_bar_label() -> String:
	return ""
