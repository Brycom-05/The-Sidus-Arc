class_name DamageEffect extends CardEffect

const SpellAnimation = preload("res://Cards/CardEffects/spell_animation.gd")

const FLOAT_OFFSET := Vector2(0, -40)
const DAMAGE_COLOR := Color(1.0, 0.3, 0.3)
const PROJECTILE_HEIGHT := Vector2(0, -24)

var source: MapCharacter
var target_cells: Array[Vector2i]
var amount: float
var damage_by_cell: Dictionary
var center_cell: Vector2i
var adjacent_bonus: float
var animation_kind: int

func _init(
	p_source: MapCharacter,
	p_cells: Array[Vector2i],
	p_amount: float,
	p_damage_by_cell: Dictionary = {},
	p_center_cell: Vector2i = Vector2i(-1, -1),
	p_adjacent_bonus: float = 0.0,
	p_animation_kind: int = SpellAnimation.Kind.NONE
) -> void:
	source = p_source
	target_cells = p_cells
	amount = p_amount
	damage_by_cell = p_damage_by_cell.duplicate()
	center_cell = p_center_cell
	adjacent_bonus = p_adjacent_bonus
	animation_kind = p_animation_kind

func get_affected_cells() -> Array[Vector2i]:
	return target_cells

func apply(spell_audio: AudioStreamPlayer = null) -> void:
	# A caster that died during the turn cannot finish its attack.
	if not is_instance_valid(source) or source.is_dead or target_cells.is_empty():
		return
	_play_cast_sound(spell_audio)
	var map := HexMap.instance()
	source.play_attack()
	if animation_kind == SpellAnimation.Kind.NONE:
		_apply_damage(map)
		return

	# The projectile visually travels to the selected tile center. For an area
	# attack, center_cell is the chosen target, not whichever splash cell happens
	# to be first in target_cells.
	var impact_cell: Vector2i = center_cell if target_cells.has(center_cell) else target_cells[0]
	var start_position := source.global_position + PROJECTILE_HEIGHT
	var impact_position := map.base_layer.to_global(map.base_layer.map_to_local(impact_cell))
	var animation := SpellAnimation.new(animation_kind)
	map.add_child(animation)
	await animation.fly(start_position, impact_position + PROJECTILE_HEIGHT)

	# Keep all original target selection, per-cell damage, defense, and adjacency
	# calculations intact; only their timing is delayed until projectile impact.
	if is_instance_valid(source) and not source.is_dead:
		_apply_damage(map)
	await animation.burst()
	animation.queue_free()

func _apply_damage(map: HexMap) -> void:
	var close_range_cells: Array[Vector2i] = []
	if adjacent_bonus > 0.0:
		# Check after movement resolves so a planned move can create a close-range shot.
		close_range_cells = map.get_cells_in_range(source.get_tile(), 1)
	for cell: Vector2i in target_cells:
		var target := map.get_character_at(cell)
		if target == null or not source.is_enemy_of(target):
			continue
		var base_damage := float(damage_by_cell.get(cell, amount))
		if cell == center_cell and adjacent_bonus > 0.0 and close_range_cells.has(cell):
			base_damage += adjacent_bonus
		var text_position := target.global_position + FLOAT_OFFSET
		var applied_damage := target.get_damage_after_defenses(base_damage)
		target.flash_hit()
		var damage_text := "BLOCKED" if applied_damage <= 0.0 else "-" + _format_damage(applied_damage)
		map.spawn_floating_text(text_position, damage_text, DAMAGE_COLOR)
		target.take_damage(applied_damage)

func _format_damage(value: float) -> String:
	if is_equal_approx(value, roundf(value)):
		return str(roundi(value))
	return "%.2f" % value
