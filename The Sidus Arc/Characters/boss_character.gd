class_name BossCharacter extends EnemyCharacter

const BOSS_MAX_HP := 14
const BOSS_ATTACK_RANGE := 8
const SPELL_DAMAGE := 2
const SPELL_COUNT := 3

func _init(p_deck: Deck, sprite_texture: Texture2D = null) -> void:
	super(p_deck, sprite_texture)
	max_hp = BOSS_MAX_HP
	hp = max_hp
	# The project has no dedicated boss sprite yet. Use the existing character
	# portrait at a larger scale and tint it purple to distinguish the boss.
	scale *= 1.5
	modulate = Color(0.72, 0.35, 0.95)


# The boss advances until the player is in range, then telegraphs a three-spell
# volley. Each spell targets a different tile in a fan around the player's tile.
func pick_move() -> bool:
	var map := HexMap.instance()
	var player := _find_player(map)
	if player == null:
		return false

	if not map.get_cells_in_range(get_tile(), BOSS_ATTACK_RANGE).has(player.get_tile()):
		return super.pick_move()

	for target_cell: Vector2i in _get_spell_targets(player.get_tile(), map):
		var spell_cells: Array[Vector2i] = [target_cell]
		queue_effect(DamageEffect.new(self, spell_cells, SPELL_DAMAGE))
	return true


func _find_player(map: HexMap) -> PlayerCharacter:
	for character: MapCharacter in map.get_characters():
		if character is PlayerCharacter and not character.is_dead:
			return character
	return null


func _get_spell_targets(player_cell: Vector2i, map: HexMap) -> Array[Vector2i]:
	var targets: Array[Vector2i] = [player_cell]
	var player_local := map.base_layer.map_to_local(player_cell)
	var boss_local := map.base_layer.map_to_local(get_tile())
	var direction := (player_local - boss_local).normalized()
	if direction.is_zero_approx():
		direction = Vector2.RIGHT
	var perpendicular := Vector2(-direction.y, direction.x)

	var left_cell := Vector2i(-1, -1)
	var right_cell := Vector2i(-1, -1)
	var left_score := INF
	var right_score := -INF
	var neighbors: Array[Vector2i] = map.base_layer.get_surrounding_cells(player_cell)

	for cell: Vector2i in neighbors:
		if map.base_layer.get_cell_source_id(cell) == -1 or map.mountain_cells.has(cell):
			continue
		var offset := map.base_layer.map_to_local(cell) - player_local
		var side := offset.dot(perpendicular)
		if side < left_score:
			left_score = side
			left_cell = cell
		if side > right_score:
			right_score = side
			right_cell = cell

	if left_cell.x >= 0 and not targets.has(left_cell):
		targets.append(left_cell)
	if right_cell.x >= 0 and not targets.has(right_cell):
		targets.append(right_cell)

	# Near map edges or mountains, fill any missing spell lanes with the next
	# closest walkable cells so the boss still casts three distinct spells.
	if targets.size() < SPELL_COUNT:
		for cell: Vector2i in map.get_cells_in_range(player_cell, 2):
			if not targets.has(cell):
				targets.append(cell)
			if targets.size() >= SPELL_COUNT:
				break

	# A completely blocked edge case should still produce three distinct lanes.
	if targets.size() < SPELL_COUNT:
		for cell: Vector2i in map.base_layer.get_used_cells():
			if not targets.has(cell) and not map.mountain_cells.has(cell):
				targets.append(cell)
			if targets.size() >= SPELL_COUNT:
				break

	return targets
