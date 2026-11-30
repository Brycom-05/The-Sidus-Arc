class_name DamageEffect extends CardEffect

const FLOAT_OFFSET := Vector2(0, -40)
const DAMAGE_COLOR := Color(1.0, 0.3, 0.3)

var source: MapCharacter
var target_cells: Array[Vector2i]
var amount: float
var damage_by_cell: Dictionary
var center_cell: Vector2i
var adjacent_bonus: float

func _init(
	p_source: MapCharacter,
	p_cells: Array[Vector2i],
	p_amount: float,
	p_damage_by_cell: Dictionary = {},
	p_center_cell: Vector2i = Vector2i(-1, -1),
	p_adjacent_bonus: float = 0.0
) -> void:
	source = p_source
	target_cells = p_cells
	amount = p_amount
	damage_by_cell = p_damage_by_cell.duplicate()
	center_cell = p_center_cell
	adjacent_bonus = p_adjacent_bonus

func get_affected_cells() -> Array[Vector2i]:
	return target_cells

func apply() -> void:
	# A caster that died during the turn cannot finish its attack.
	if not is_instance_valid(source) or source.is_dead:
		return
	var map := HexMap.instance()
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
