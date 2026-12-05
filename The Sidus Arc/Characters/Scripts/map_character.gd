class_name MapCharacter extends Node2D

enum Team { PLAYER, ENEMY }

signal died
signal health_changed

static var NUMBER_OF_CHARACTERS: int = 0
	
@onready var animated_sprite: AnimatedSprite2D = get_node_or_null("AnimatedSprite2D")

var id: int
var team: Team = Team.PLAYER
var max_hp: float = 10.0 # tentative
var hp: float = 10.0 # tentative
var is_dead := false
var _card_effects: Array[CardEffect] = []
var _tile: Vector2i = Vector2i(0, 0)
var mana_pool := ManaPool.new(0.0)

# Animation 
var _current_animation: StringName = &""
var is_moving:bool = false
var is_attacking:bool = false
var _pending_attacks := 0
var _health_bar_top_padding := 28.0

func _init() -> void:
	id = NUMBER_OF_CHARACTERS
	NUMBER_OF_CHARACTERS += 1
	hp = max_hp
	scale = Vector2(0.5, 0.5)

func _ready() -> void:
	if animated_sprite != null:
		animated_sprite.animation_finished.connect(_on_animation_finished)
	_update_animation()
	queue_redraw()


func _add_static_sprite(texture: Texture2D, offset: Vector2 = Vector2.ZERO, flip_h: bool = false) -> void:
	var sprite := AnimatedSprite2D.new()
	sprite.name = "AnimatedSprite2D"
	sprite.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	sprite.offset = offset
	sprite.flip_h = flip_h
	sprite.sprite_frames = SpriteFrames.new()
	sprite.sprite_frames.add_animation(&"idle")
	sprite.sprite_frames.add_frame(&"idle", texture)
	add_child(sprite)
	_health_bar_top_padding = 0.0


func set_moving(value: bool) -> void:
	if is_dead:
		return

	is_moving = value
	_update_animation()


func _update_animation() -> void:
	var next_animation: StringName

	if is_dead:
		next_animation = &"death"
	elif is_attacking:
		next_animation = &"attack"
	elif is_moving:
		next_animation = &"walk"
	else:
		next_animation = &"idle"

	play_animation(next_animation)


func play_animation(animation_name: StringName) -> void:
	if not _has_animation(animation_name):
		return

	# Don't restart an animation that is already playing.
	if _current_animation == animation_name:
		return

	_current_animation = animation_name
	animated_sprite.play(animation_name)


func play_attack() -> void:
	if is_dead or not _has_animation(&"attack"):
		return

	if is_attacking:
		_pending_attacks += 1
		return

	is_attacking = true
	_update_animation()


func _on_animation_finished() -> void:
	if is_dead or animated_sprite.animation != &"attack":
		return

	if _pending_attacks > 0:
		_pending_attacks -= 1
		animated_sprite.set_frame_and_progress(0, 0.0)
		animated_sprite.play(&"attack")
		return

	is_attacking = false
	_update_animation()


func _has_animation(animation_name: StringName) -> bool:
	if animated_sprite == null or animated_sprite.sprite_frames == null:
		return false
	var frames := animated_sprite.sprite_frames
	return frames.has_animation(animation_name) and frames.get_frame_count(animation_name) > 0


func get_damage_after_defenses(amount: float) -> float:
	return maxf(amount, 0.0)

func take_damage(amount: float) -> void:
	if is_dead or amount <= 0.0:
		return
	hp = maxf(hp - amount, 0.0)
	health_changed.emit()
	queue_redraw()
	print("Character ", id, " took ", amount, " damage, hp: ", hp)
	if hp <= 0.0:
		is_dead = true
		is_attacking = false
		is_moving = false
		_pending_attacks = 0

		_update_animation()
	
		died.emit()

## Enemy health bars are drawn directly on the character so they follow movement
## and do not require additional scene nodes.
func _draw() -> void:
	if team != Team.ENEMY or is_dead:
		return
		
	var bar_rect := get_health_bar_rect()
	var scale_x := maxf(absf(scale.x), 0.001)
	var scale_y := maxf(absf(scale.y), 0.001)
	var ratio := clampf(hp / maxf(max_hp, 1.0), 0.0, 1.0)

	draw_rect(bar_rect, Color(0.035, 0.035, 0.055, 0.92))
	var fill_rect := Rect2(
		bar_rect.position + Vector2(1.0 / scale_x, 1.0 / scale_y),
		Vector2(maxf((bar_rect.size.x - 2.0 / scale_x) * ratio, 0.0), maxf(bar_rect.size.y - 2.0 / scale_y, 0.0))
	)
	draw_rect(fill_rect, get_health_bar_color())
	draw_rect(bar_rect, Color(0.92, 0.94, 1.0, 0.95), false, 1.0 / maxf(scale_x, scale_y))

	var label := get_health_bar_label()
	if label.is_empty():
		return
	var font_size := maxi(8, roundi(9.0 / scale_y))
	var label_position := bar_rect.position - Vector2(0.0, 2.0 / scale_y)
	draw_string(
		ThemeDB.fallback_font,
		label_position,
		label,
		HORIZONTAL_ALIGNMENT_CENTER,
		bar_rect.size.x,
		font_size,
		Color(1.0, 1.0, 1.0, 1.0)
	)

func get_health_bar_rect() -> Rect2:
	var scale_x := maxf(absf(scale.x), 0.001)
	var scale_y := maxf(absf(scale.y), 0.001)
	var width := get_health_bar_width() / scale_x
	var sprite_top := get_animated_sprite_rect().position.y * scale_y - _health_bar_top_padding
	return Rect2(-width * 0.5, (sprite_top - 11.0) / scale_y, width, 5.0 / scale_y)

func get_health_bar_width() -> float:
	var rendered_sprite_width := get_animated_sprite_rect().size.x * absf(scale.x)
	if is_zero_approx(rendered_sprite_width):
		return 48.0
	return clampf(rendered_sprite_width * 0.72, 36.0, 78.0)

func get_health_bar_color() -> Color:
	return Color(0.88, 0.20, 0.24, 1.0)

func get_health_bar_label() -> String:
	return "%s/%s" % [_format_health(hp), _format_health(max_hp)]

func _format_health(value: float) -> String:
	if is_equal_approx(value, roundf(value)):
		return str(roundi(value))
	return "%.1f" % value

# Add a little white flash when struck
# feedback for damage effect
func flash_hit() -> void:
	var base_color := modulate
	var tween := create_tween()
	tween.tween_property(self, "modulate", Color.WHITE, 0.08)
	tween.tween_property(self, "modulate", base_color, 0.15)

func move_character(dest: Vector2i) -> void:
	_tile = dest

func get_tile() -> Vector2i:
	return _tile

func get_card_effects() -> Array[CardEffect]:
	return _card_effects

func next_turn() -> void:
	clear_card_effects()

func clear_card_effects() -> void:
	_card_effects.clear()

func queue_effect(effect: CardEffect) -> void:
	_card_effects.push_back(effect)

func is_enemy_of(other: MapCharacter) -> bool:
	return other != null and other.team != team
	
# Helper function to get the sprite_rect required for HP bar	
func get_animated_sprite_rect() -> Rect2:
	if animated_sprite == null or animated_sprite.sprite_frames == null:
		return Rect2()

	var frames := animated_sprite.sprite_frames
	var anim := animated_sprite.animation

	if not frames.has_animation(anim):
		return Rect2()

	var frame_count := frames.get_frame_count(anim)
	if frame_count <= 0:
		return Rect2()

	var frame_index := clampi(animated_sprite.frame, 0, frame_count - 1)
	var frame_texture := frames.get_frame_texture(anim, frame_index)

	if frame_texture == null:
		return Rect2()

	var texture_size := frame_texture.get_size()
	var local_position := animated_sprite.offset

	if animated_sprite.centered:
		local_position -= texture_size / 2.0

	# Account for AnimatedSprite2D's scale and position.
	var p1 := animated_sprite.position + local_position * animated_sprite.scale
	var p2 := animated_sprite.position + (local_position + texture_size) * animated_sprite.scale

	return Rect2(p1.min(p2), (p2 - p1).abs())
