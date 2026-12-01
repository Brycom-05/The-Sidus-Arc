class_name AttackCapability extends CardCapability

const SpellAnimation = preload("res://Cards/CardEffects/spell_animation.gd")

var max_attack_range: int
var damage: float
var area_radius: int
var splash_damage: float
var adjacent_bonus: float
var animation_kind: int

func _init(
	p_max_attack_range: int,
	card_damage: float,
	p_area_radius: int = 0,
	p_splash_damage: float = -1.0,
	p_adjacent_bonus: float = 0.0,
	p_animation_kind: int = SpellAnimation.Kind.NONE
) -> void:
	max_attack_range = p_max_attack_range
	damage = card_damage
	area_radius = p_area_radius
	splash_damage = p_splash_damage
	adjacent_bonus = p_adjacent_bonus
	animation_kind = p_animation_kind

func get_area_radius() -> int:
	return area_radius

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
	var damage_by_cell: Dictionary = {}
	for cell: Vector2i in map.get_footprint(target_cell, area_radius):
		if map.mountain_cells.has(cell):
			continue
		cells.append(cell)
		if splash_damage >= 0.0 and cell != target_cell:
			damage_by_cell[cell] = splash_damage
		else:
			damage_by_cell[cell] = damage
	return DamageEffect.new(
		caster, cells, damage, damage_by_cell, target_cell, adjacent_bonus, animation_kind
	)

# override from card_capability
func get_summary() -> String:
	var text := "Dmg %d Rng %d" % [damage, max_attack_range]
	if area_radius > 0:
		text += "\nArea %d" % area_radius
	return text
