class_name BossCharacter extends EnemyCharacter

const PHASE_ONE_HP := 8.0
const PHASE_TWO_HP := 10.0
const BOSS_ATTACK_RANGE := 8
const SPELL_DAMAGE := 3.0
const SOUL_BRAND_DAMAGE := 3.0
const SPELL_COUNT := 3
const SOUL_BRAND_RADIUS := 1
const PHASE_ONE_BRAND_INTERVAL := 3
const SHIELDED_DAMAGE_MULTIPLIER := 0.25
const PHASE_ONE_SUMMON_INTERVAL := 3
const PHASE_TWO_SUMMON_INTERVAL := 2
const MAX_MINIONS := 2
const GUARD_DAMAGE_MULTIPLIER := 0.5
const EXPOSED_DAMAGE_MULTIPLIER := 1.5
const EXPOSED_SPELL_DAMAGE := 2.0
const STANCE_DURATION_TURNS := 2

enum BossStance { ARCANE_GUARD, CHANNELING, EXPOSED }

const BOSS_TINT := Color(0.72, 0.35, 0.95, 1.0)
const STAGGER_TINT := Color(1.0, 0.83, 0.42, 1.0)
const GUARD_TINT := Color(0.68, 0.38, 0.95, 1.0)
const CHANNELING_TINT := Color(0.35, 0.75, 1.0, 1.0)
const EXPOSED_TINT := Color(1.0, 0.78, 0.35, 1.0)

var _ward_crystals: Array[WardCrystal] = []
var _phase_two := false
var _staggered := false
var _stagger_window_started := false
var _attack_pattern_index := 0
var _active_boss_turns := 0
var _boss_stance: int = BossStance.ARCANE_GUARD
var _last_announced_stance := -1
var _stance_description_label: Label
var _minion_texture: Texture2D

#func _init(p_deck: Deck, sprite_texture: Texture2D = null) -> void:
	#super(p_deck, sprite_texture)
	#max_hp = PHASE_ONE_HP
	#hp = max_hp
	#_minion_texture = sprite_texture
	#scale *= 1.5
	#modulate = BOSS_TINT

func _ready() -> void:
	if not died.is_connected(_on_boss_died):
		died.connect(_on_boss_died)
	_create_stance_description_label()
	queue_redraw()

func set_ward_crystals(crystals: Array[WardCrystal]) -> void:
	_ward_crystals.clear()
	for crystal: WardCrystal in crystals:
		_ward_crystals.append(crystal)
		if not crystal.died.is_connected(_on_ward_crystal_died):
			crystal.died.connect(_on_ward_crystal_died)
	if _active_ward_count() == 0:
		_begin_stagger()

func next_turn() -> void:
	super.next_turn()
	if _staggered:
		if not _stagger_window_started:
			# The player gets the upcoming planning phase to attack the exposed boss.
			_stagger_window_started = true
			queue_redraw()
		else:
			_enter_phase_two()

func get_damage_after_defenses(amount: float) -> float:
	var base_damage := maxf(amount, 0.0)
	if _phase_two:
		match _boss_stance:
			BossStance.ARCANE_GUARD:
				return base_damage * GUARD_DAMAGE_MULTIPLIER
			BossStance.EXPOSED:
				return base_damage * EXPOSED_DAMAGE_MULTIPLIER
			_:
				return base_damage
	if _staggered and _stagger_window_started:
		return base_damage
	# The boss remains heavily protected until the one-turn stagger window begins.
	var reduced_damage := base_damage * SHIELDED_DAMAGE_MULTIPLIER
	# Phase I cannot be skipped by nuking the boss before the Ward Crystals are gone.
	return minf(reduced_damage, maxf(hp - 1.0, 0.0))

func get_health_bar_width() -> float:
	return 112.0

func get_health_bar_color() -> Color:
	if _staggered:
		return Color(1.0, 0.78, 0.28, 1.0)
	if _phase_two:
		match _boss_stance:
			BossStance.ARCANE_GUARD:
				return GUARD_TINT
			BossStance.CHANNELING:
				return CHANNELING_TINT
			BossStance.EXPOSED:
				return EXPOSED_TINT
	return Color(0.72, 0.34, 1.0, 1.0)

func get_health_bar_label() -> String:
	if _staggered:
		return "STAGGER %s/%s" % [_format_health(hp), _format_health(max_hp)]
	if _phase_two:
		var stance_name := "GUARD"
		match _boss_stance:
			BossStance.CHANNELING:
				stance_name = "CHANNELING"
			BossStance.EXPOSED:
				stance_name = "EXPOSED"
		return "%s | %s/%s" % [stance_name, _format_health(hp), _format_health(max_hp)]
	if _active_ward_count() > 0:
		return "WARDED x%d | %s/%s" % [
			_active_ward_count(), _format_health(hp), _format_health(max_hp)
		]
	return "PHASE I %s/%s" % [_format_health(hp), _format_health(max_hp)]

func pick_move() -> bool:
	var map := HexMap.instance()
	var player := _find_player(map)
	if player == null:
		return false

	if not _phase_two and not _staggered and _active_ward_count() == 0:
		_begin_stagger()
	if _staggered:
		return true

	var player_in_range := map.get_cells_in_range(get_tile(), BOSS_ATTACK_RANGE).has(player.get_tile())
	var player_in_sight := map.has_line_of_sight(get_tile(), player.get_tile())
	if not player_in_range or not player_in_sight:
		# Reposition toward the nearest tile with a clear firing lane. This lets
		# the boss navigate around mountains instead of remaining stuck behind one.
		if _queue_reposition_for_firing_lane(player, map):
			return true
		# Fall back to the regular enemy pathfinder if no firing tile is reachable.
		return super.pick_move()

	# Count committed attacks rather than approach moves, so the special attack
	# cadence remains predictable even while the boss is chasing the player.
	_active_boss_turns += 1
	var summon_interval := PHASE_TWO_SUMMON_INTERVAL if _phase_two else PHASE_ONE_SUMMON_INTERVAL
	if _active_boss_turns % summon_interval == 0:
		_summon_minion(map)

	if _phase_two:
		# Each stance remains active for two committed boss attacks, giving the
		# player more time to recognize its effect and plan around it.
		var stance_index := floori(
			float(_active_boss_turns - 1) / float(STANCE_DURATION_TURNS)
		) % 3
		if stance_index != _last_announced_stance:
			_set_boss_stance(stance_index, map)
		match _boss_stance:
			BossStance.ARCANE_GUARD:
				var guard_targets := _get_triple_volley_targets(player, map)
				guard_targets = _ensure_three_spell_targets(guard_targets, player, map)
				for target_cell: Vector2i in guard_targets:
					queue_effect(DamageEffect.new(self, [target_cell], SPELL_DAMAGE))
				return true
			BossStance.CHANNELING:
				# A one-hex step stays inside this marked blast; the player must use
				# a longer movement card or deliberately accept the area damage.
				var brand_cells := map.get_footprint(player.get_tile(), SOUL_BRAND_RADIUS)
				queue_effect(DamageEffect.new(self, brand_cells, SOUL_BRAND_DAMAGE))
				map.spawn_floating_text(
					player.global_position + Vector2(0, -62),
					"SOUL BRAND - MOVE 2+ HEXES",
					Color(1.0, 0.35, 0.82, 1.0)
				)
				return true
			BossStance.EXPOSED:
				# The boss hits less hard while exposed, but takes 50% extra damage.
				var exposed_targets := _get_arcane_sweep_targets(player, map)
				for target_cell: Vector2i in exposed_targets:
					queue_effect(DamageEffect.new(self, [target_cell], EXPOSED_SPELL_DAMAGE))
				return true

	# Phase I keeps the existing Ward Crystal objective and attack cadence.
	var brand_interval := PHASE_ONE_BRAND_INTERVAL
	if _active_boss_turns % brand_interval == 0:
		var phase_one_brand_cells := map.get_footprint(player.get_tile(), SOUL_BRAND_RADIUS)
		queue_effect(DamageEffect.new(self, phase_one_brand_cells, SOUL_BRAND_DAMAGE))
		map.spawn_floating_text(
			player.global_position + Vector2(0, -62),
			"SOUL BRAND - MOVE 2+ HEXES",
			Color(1.0, 0.35, 0.82, 1.0)
		)
		_attack_pattern_index += 1
		return true

	var targets: Array[Vector2i] = []
	match _attack_pattern_index % 2:
		0:
			targets = _get_triple_volley_targets(player, map)
		_:
			targets = _get_arcane_sweep_targets(player, map)
	targets = _ensure_three_spell_targets(targets, player, map)
	for target_cell: Vector2i in targets:
		queue_effect(DamageEffect.new(self, [target_cell], SPELL_DAMAGE))
	_attack_pattern_index += 1
	return true

## Queue one step along the shortest open path to a tile that is both
## within spell range and has line of sight to the player.
func _queue_reposition_for_firing_lane(player: PlayerCharacter, map: HexMap) -> bool:
	var start_cell := get_tile()
	var player_cell := player.get_tile()
	var visited: Dictionary = {start_cell: true}
	var previous: Dictionary = {}
	var frontier: Array[Vector2i] = [start_cell]
	var destination := Vector2i(-1, -1)

	# Breadth-first search finds the nearest firing position while treating
	# mountains, map edges, and occupied cells as impassable.
	while not frontier.is_empty():
		var current: Vector2i = frontier.pop_front()
		if current != start_cell:
			var in_range := map.get_cells_in_range(current, BOSS_ATTACK_RANGE).has(player_cell)
			if in_range and map.has_line_of_sight(current, player_cell):
				destination = current
				break

		for neighbor: Vector2i in map.base_layer.get_surrounding_cells(current):
			if visited.has(neighbor) or not map.can_place_character(self, neighbor):
				continue
			visited[neighbor] = true
			previous[neighbor] = current
			frontier.append(neighbor)

	if destination.x < 0:
		return false

	# Reconstruct only the first step; the boss can continue repositioning on
	# later turns if the player changes position or blocks the new lane.
	var first_step := destination
	while previous.has(first_step) and previous[first_step] != start_cell:
		first_step = previous[first_step]
	if not map.can_place_character(self, first_step):
		return false

	queue_effect(MoveEffect.new(self, first_step))
	map.spawn_floating_text(
		global_position + Vector2(0, -62),
		"REPOSITIONING",
		Color(0.55, 0.82, 1.0, 1.0)
	)
	return true


func _create_stance_description_label() -> void:
	_stance_description_label = Label.new()
	_stance_description_label.name = "BossStanceDescription"
	_stance_description_label.size = Vector2(280.0, 54.0)
	_stance_description_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_stance_description_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	_stance_description_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_stance_description_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_stance_description_label.add_theme_font_size_override("font_size", 11)
	_stance_description_label.add_theme_color_override("font_color", Color(1.0, 1.0, 1.0))
	_stance_description_label.add_theme_color_override(
		"font_outline_color", Color(0.025, 0.02, 0.04, 0.98)
	)
	_stance_description_label.add_theme_constant_override("outline_size", 4)
	_stance_description_label.z_index = 20
	_stance_description_label.visible = false
	add_child(_stance_description_label)

	# Counter the boss sprite's scale so the description stays readable at a
	# consistent screen size, and position it just above the health bar.
	var safe_scale := Vector2(maxf(absf(scale.x), 0.001), maxf(absf(scale.y), 0.001))
	_stance_description_label.scale = Vector2(1.0 / safe_scale.x, 1.0 / safe_scale.y)
	#var sprite_top := get_rect().position.y * scale.y
	#_stance_description_label.position = Vector2(
		#-(_stance_description_label.size.x * 0.5) / safe_scale.x,
		#(sprite_top - 68.0) / safe_scale.y
	#)

func _set_boss_stance(stance: int, map: HexMap) -> void:
	_boss_stance = stance
	_last_announced_stance = stance
	var stance_message := "ARCANE GUARD: 50% LESS DAMAGE"
	var description := "ARCANE GUARD\nTakes 50% less damage. Triple Volley targets 3 tiles.\nLasts 2 boss attacks."
	var stance_color := GUARD_TINT
	match _boss_stance:
		BossStance.CHANNELING:
			stance_message = "CHANNELING: SOUL BRAND"
			description = "CHANNELING\nSoul Brand hits a radius-1 area around your position. Move 2+ hexes to escape.\nLasts 2 boss attacks."
			stance_color = CHANNELING_TINT
		BossStance.EXPOSED:
			stance_message = "EXPOSED: 50% MORE DAMAGE TAKEN"
			description = "EXPOSED\nTakes 50% more damage. Arcane Sweep attacks 3 tiles in a line.\nLasts 2 boss attacks."
			stance_color = EXPOSED_TINT
	modulate = stance_color
	if is_instance_valid(_stance_description_label):
		_stance_description_label.text = description
		_stance_description_label.visible = _phase_two
	queue_redraw()
	health_changed.emit()
	map.spawn_floating_text(global_position + Vector2(0, -112), stance_message, stance_color)

func _find_player(map: HexMap) -> PlayerCharacter:
	for character: MapCharacter in map.get_characters():
		if character is PlayerCharacter and not character.is_dead:
			return character as PlayerCharacter
	return null

func _active_ward_count() -> int:
	var count := 0
	for crystal: WardCrystal in _ward_crystals:
		if is_instance_valid(crystal) and not crystal.is_dead:
			count += 1
	return count

func _on_ward_crystal_died() -> void:
	if not _phase_two and not _staggered and _active_ward_count() == 0:
		_begin_stagger()

func _begin_stagger() -> void:
	_staggered = true
	_stagger_window_started = false
	modulate = STAGGER_TINT
	queue_redraw()
	var map := HexMap.instance()
	if map != null:
		map.spawn_floating_text(global_position + Vector2(0, -72), "WARDS BROKEN - STAGGERED", STAGGER_TINT)

func _enter_phase_two() -> void:
	_phase_two = true
	_staggered = false
	_stagger_window_started = false
	max_hp = PHASE_TWO_HP
	hp = PHASE_TWO_HP
	_active_boss_turns = 0
	_attack_pattern_index = 0
	_boss_stance = BossStance.ARCANE_GUARD
	_last_announced_stance = -1
	if is_instance_valid(_stance_description_label):
		_stance_description_label.visible = false
	modulate = GUARD_TINT
	health_changed.emit()
	queue_redraw()
	var map := HexMap.instance()
	if map != null:
		map.spawn_floating_text(global_position + Vector2(0, -72), "PHASE II", Color(0.82, 0.45, 1.0))

func _summon_minion(map: HexMap) -> void:
	var minion_count := 0
	for character: MapCharacter in map.get_characters():
		if character.is_in_group("boss_minion") and not character.is_dead:
			minion_count += 1
	if minion_count >= MAX_MINIONS:
		return

	var spawn_candidates: Array[Vector2i] = []
	for cell: Vector2i in map.base_layer.get_surrounding_cells(get_tile()):
		if map.can_place_character(null, cell):
			spawn_candidates.append(cell)
	if spawn_candidates.is_empty():
		for cell: Vector2i in map.get_cells_in_range(get_tile(), 2):
			if map.can_place_character(null, cell):
				spawn_candidates.append(cell)
	if spawn_candidates.is_empty():
		return

	var minion := EnemyCharacter.new(
		CardDatabase.create_deck_from_ids([1, 1]),
		_minion_texture
	)
	minion.max_hp = 2.0
	minion.hp = minion.max_hp
	minion.modulate = Color(1.0, 0.72, 0.48, 1.0)
	minion.add_to_group("boss_minion")
	map.add_character(minion)
	map.place_character(minion, spawn_candidates.pick_random())
	map.spawn_floating_text(minion.global_position + Vector2(0, -38), "SUMMONED", Color(1.0, 0.72, 0.48))

func _get_triple_volley_targets(player: PlayerCharacter, map: HexMap) -> Array[Vector2i]:
	var targets: Array[Vector2i] = [player.get_tile()]
	var legal_neighbors: Array[Vector2i] = []
	for cell: Vector2i in map.base_layer.get_surrounding_cells(player.get_tile()):
		if map.can_place_character(player, cell):
			legal_neighbors.append(cell)
	var target_neighbor_count := mini(2, maxi(legal_neighbors.size() - 1, 0))
	if target_neighbor_count <= 0:
		return targets

	var player_local := map.base_layer.map_to_local(player.get_tile())
	var boss_local := map.base_layer.map_to_local(get_tile())
	var direction := (player_local - boss_local).normalized()
	if direction.is_zero_approx():
		direction = Vector2.RIGHT
	var perpendicular := Vector2(-direction.y, direction.x)
	var scored_neighbors: Array[Dictionary] = []
	for cell: Vector2i in legal_neighbors:
		var offset := map.base_layer.map_to_local(cell) - player_local
		scored_neighbors.append({"cell": cell, "side": offset.dot(perpendicular)})
	scored_neighbors.sort_custom(func(a: Dictionary, b: Dictionary) -> bool:
		return float(a["side"]) < float(b["side"])
	)
	var first_target: Vector2i = scored_neighbors[0]["cell"]
	targets.append(first_target)
	if target_neighbor_count >= 2:
		var last_target: Vector2i = scored_neighbors[scored_neighbors.size() - 1]["cell"]
		targets.append(last_target)
	return targets

func _get_expanding_burst_targets(player: PlayerCharacter, map: HexMap) -> Array[Vector2i]:
	var inner_cells := map.get_footprint(get_tile(), 1)
	var outer_cells := map.get_footprint(get_tile(), 2)
	var ring_cells: Array[Vector2i] = []
	for cell: Vector2i in outer_cells:
		if inner_cells.has(cell) or map.mountain_cells.has(cell):
			continue
		ring_cells.append(cell)
	var player_local := map.base_layer.map_to_local(player.get_tile())
	ring_cells.sort_custom(func(a: Vector2i, b: Vector2i) -> bool:
		var a_distance := map.base_layer.map_to_local(a).distance_squared_to(player_local)
		var b_distance := map.base_layer.map_to_local(b).distance_squared_to(player_local)
		return a_distance < b_distance
	)
	var targets: Array[Vector2i] = []
	for cell: Vector2i in ring_cells:
		targets.append(cell)
		if targets.size() >= SPELL_COUNT:
			break
	return targets

func _get_arcane_sweep_targets(player: PlayerCharacter, map: HexMap) -> Array[Vector2i]:
	var targets: Array[Vector2i] = [player.get_tile()]
	var toward_boss := _nearest_neighbor_toward(player.get_tile(), get_tile(), map, Vector2i(-1, -1))
	if toward_boss.x >= 0:
		targets.append(toward_boss)
		var second_step := _nearest_neighbor_toward(toward_boss, get_tile(), map, player.get_tile())
		if second_step.x >= 0 and not targets.has(second_step):
			targets.append(second_step)
	return targets

func _nearest_neighbor_toward(origin: Vector2i, destination: Vector2i, map: HexMap, excluded: Vector2i) -> Vector2i:
	var origin_local := map.base_layer.map_to_local(origin)
	var destination_local := map.base_layer.map_to_local(destination)
	var direction := (destination_local - origin_local).normalized()
	var best_cell := Vector2i(-1, -1)
	var best_score := -INF
	for cell: Vector2i in map.base_layer.get_surrounding_cells(origin):
		if cell == excluded or map.base_layer.get_cell_source_id(cell) == -1 or map.mountain_cells.has(cell):
			continue
		var offset := map.base_layer.map_to_local(cell) - origin_local
		var score := offset.normalized().dot(direction)
		if score > best_score:
			best_score = score
			best_cell = cell
	return best_cell

func _ensure_three_spell_targets(
	targets: Array[Vector2i], player: PlayerCharacter, map: HexMap
) -> Array[Vector2i]:
	var unique_targets: Array[Vector2i] = []
	for cell: Vector2i in targets:
		if map.base_layer.get_cell_source_id(cell) != -1 and not map.mountain_cells.has(cell) and not unique_targets.has(cell):
			unique_targets.append(cell)
	for cell: Vector2i in map.get_cells_in_range(player.get_tile(), 3):
		if unique_targets.size() >= SPELL_COUNT:
			break
		if not unique_targets.has(cell):
			unique_targets.append(cell)

	# Do not alter attack targets just to preserve a guaranteed safe adjacent
	# tile. Soul Brand is the dedicated pattern that requires more than a
	# one-hex step to escape.
	return unique_targets

func _on_boss_died() -> void:
	var map := HexMap.instance()
	if map == null:
		return
	# Summoned minions vanish with the boss so the encounter ends with the boss kill.
	for character: MapCharacter in map.get_characters().duplicate():
		if character.is_in_group("boss_minion"):
			character.is_dead = true
			map.remove_character(character)
			character.queue_free()
