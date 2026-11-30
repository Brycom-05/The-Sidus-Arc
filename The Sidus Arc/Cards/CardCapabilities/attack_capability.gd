class_name AttackCapability extends CardCapability

var max_attack_range: int
var damage: float
var area_radius: int
var _animation: SpellAnimation.Kind

## _get_attacked_tiles should take the main tile as parameter and return Array[Vector2i]
func _init(
	p_max_attack_range: int, card_damage: int, p_area_radius: int = 0,
	p_animation: SpellAnimation.Kind = SpellAnimation.Kind.NONE
) -> void:
	max_attack_range = p_max_attack_range
	damage = card_damage
	area_radius = p_area_radius
	_animation = p_animation

func get_area_radius() -> int:
	return area_radius

func get_cast_range() -> int:
	return max_attack_range

func get_valid_targets(caster: MapCharacter, map: HexMap) -> Array[Vector2i]:
	# Attacks target tiles (including empty tiles), but cannot pass through mountains.
	var targets: Array[Vector2i] = []
	for cell: Vector2i in map.get_cells_in_range(caster.get_tile(), max_attack_range):
		if map.has_line_of_sight(caster.get_tile(), cell):
			targets.append(cell)
	return targets

func build_effect(caster: MapCharacter, target_cell: Vector2i) -> CardEffect:
	var map := HexMap.instance()
	var cells: Array[Vector2i] = []
	# exclude mountains from targeted cells
	for cell in map.get_footprint(target_cell, area_radius):
		if not map.mountain_cells.has(cell):
			cells.append(cell)
	return DamageEffect.new(caster, cells, damage, _animation)

# override from card_capability
func get_reach(caster: MapCharacter, map: HexMap) -> Array[Vector2i]:
	return map.get_cells_in_range(caster.get_tile(), max_attack_range)

# override from card_capability
func get_summary() -> String:
	var text := "Dmg %d Rng %d" % [damage, max_attack_range]
	if area_radius > 0:
		text += "\nArea %d" % area_radius
	return text
