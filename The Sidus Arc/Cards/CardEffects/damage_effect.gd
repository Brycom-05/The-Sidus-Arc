class_name DamageEffect extends CardEffect

const FLOAT_OFFSET := Vector2(0, -40)
const DAMAGE_COLOR := Color(1.0, 0.3, 0.3)
const PROJECTILE_HEIGHT := Vector2(0, -24)

var source: MapCharacter
var target_cells: Array[Vector2i]
var amount: int
var _animation: SpellAnimation.Kind

func _init(
	p_source: MapCharacter, p_cells: Array[Vector2i], p_amount: int,
	p_animation: SpellAnimation.Kind = SpellAnimation.Kind.NONE
) -> void:
	source = p_source
	target_cells = p_cells
	amount = p_amount
	_animation = p_animation
	
func get_affected_cells() -> Array[Vector2i]:
	return target_cells

func apply() -> void:
	# a caster that died during the turn cannot finish its attack
	if not is_instance_valid(source) or source.is_dead or target_cells.is_empty():
		return
	var map := HexMap.instance()
	if _animation == SpellAnimation.Kind.NONE:
		_damage_targets(map)
		return
	var start := source.global_position + PROJECTILE_HEIGHT
	var impact := map.base_layer.to_global(map.base_layer.map_to_local(target_cells[0]))
	var animation := SpellAnimation.new(_animation)
	map.add_child(animation)
	await animation.fly(start, impact + PROJECTILE_HEIGHT)
	if is_instance_valid(source) and not source.is_dead:
		_damage_targets(map)
	await animation.burst()
	animation.queue_free()

func _damage_targets(map: HexMap) -> void:
	for cell in target_cells:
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
