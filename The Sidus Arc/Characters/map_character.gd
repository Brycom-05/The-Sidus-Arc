class_name MapCharacter extends Sprite2D

enum Team { PLAYER, ENEMY }

signal died
signal health_changed

static var NUMBER_OF_CHARACTERS: int = 0

var id: int
var team: Team = Team.PLAYER
var max_hp: float = 10.0 # tentative
var hp: float = 10.0 # tentative
var is_dead := false
var _card_effects: Array[CardEffect] = []
var _tile: Vector2i = Vector2i(0, 0)
var mana_pool := ManaPool.new(0.0)

func _init() -> void:
	id = NUMBER_OF_CHARACTERS
	NUMBER_OF_CHARACTERS += 1
	hp = max_hp
	scale = Vector2(0.5, 0.5)
	texture = preload("res://icon.svg")

func _ready() -> void:
	queue_redraw()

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
		died.emit()

## Enemy health bars are drawn directly on the character so they follow movement
## and do not require additional scene nodes.
func _draw() -> void:
	if team != Team.ENEMY or is_dead:
		return

	var sprite_rect := get_rect()
	var scale_x := maxf(absf(scale.x), 0.001)
	var scale_y := maxf(absf(scale.y), 0.001)
	var desired_width := get_health_bar_width()
	var bar_width := desired_width / scale_x
	var rendered_sprite_top := sprite_rect.position.y * scale_y if texture != null else -28.0
	var bar_y := (rendered_sprite_top - 11.0) / scale_y
	var bar_height := 5.0 / scale_y
	var bar_rect := Rect2(Vector2(-bar_width * 0.5, bar_y), Vector2(bar_width, bar_height))
	var ratio := clampf(hp / maxf(max_hp, 1.0), 0.0, 1.0)

	draw_rect(bar_rect, Color(0.035, 0.035, 0.055, 0.92))
	var fill_rect := Rect2(
		bar_rect.position + Vector2(1.0 / scale_x, 1.0 / scale_y),
		Vector2(maxf((bar_width - 2.0 / scale_x) * ratio, 0.0), maxf(bar_height - 2.0 / scale_y, 0.0))
	)
	draw_rect(fill_rect, get_health_bar_color())
	draw_rect(bar_rect, Color(0.92, 0.94, 1.0, 0.95), false, 1.0 / maxf(scale_x, scale_y))

	var label := get_health_bar_label()
	if label.is_empty():
		return
	var font_size := maxi(8, roundi(9.0 / scale_y))
	var label_position := Vector2(-bar_width * 0.5, bar_y - 2.0 / scale_y)
	draw_string(
		ThemeDB.fallback_font,
		label_position,
		label,
		HORIZONTAL_ALIGNMENT_CENTER,
		bar_width,
		font_size,
		Color(1.0, 1.0, 1.0, 1.0)
	)

func get_health_bar_width() -> float:
	var rendered_sprite_width := get_rect().size.x * absf(scale.x)
	if texture == null:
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
