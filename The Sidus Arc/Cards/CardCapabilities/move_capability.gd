class_name MoveCapability extends CardCapability

var _max_move_distance: int

func _init(max_move_distance: int) -> void:
	_max_move_distance = max_move_distance

func get_cast_range() -> int:
	return _max_move_distance
	
# Check if valid targetr
func get_valid_targets(caster: MapCharacter, map: HexMap) -> Array[Vector2i]:
	var targets: Array[Vector2i] = []
	for cell in map.get_cells_in_range(caster.get_tile(), _max_move_distance):
		if map.can_place_character(caster, cell):
			targets.append(cell)
	return targets

# Build move effect
func build_effect(caster: MapCharacter, destination: Vector2i) -> CardEffect:
	return MoveEffect.new(caster, destination)

# Ensure occupied tiles inside move range do not show as red
func get_reach(caster: MapCharacter, map: HexMap) -> Array[Vector2i]:
	return map.get_cells_in_range(caster.get_tile(), _max_move_distance)

# Override from card_capability
func get_summary() -> String:
	return "Move %d" % _max_move_distance
