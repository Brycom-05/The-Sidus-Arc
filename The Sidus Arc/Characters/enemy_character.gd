class_name EnemyCharacter extends MapCharacter

const HEALTH_BAR_SIZE_FRACTION := Vector2(0.42, 0.078)

var _hand: Hand

func _init(p_deck: Deck, sprite_texture: Texture2D = null, show_health: bool = false) -> void:
	super()
	team = Team.ENEMY
	max_hp = ENEMY_MAX_HP
	hp = max_hp
	if sprite_texture == null:
		modulate = Color(1, 0.4, 0.4)
	else:
		var sprite_size := texture.get_size() * scale
		texture = sprite_texture
		scale = Vector2.ONE * (sprite_size.x / texture.get_width())
		texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	if show_health:
		_add_health_bar()
	
	_hand = Hand.new(p_deck)
	_hand.draw_starting_hand()

func _add_health_bar() -> void:
	var bar := ProgressBar.new()
	bar.name = "HealthBar"
	bar.show_percentage = false
	bar.mouse_filter = Control.MOUSE_FILTER_IGNORE
	bar.z_index = 1
	bar.max_value = max_hp
	bar.value = hp

	var background := StyleBoxFlat.new()
	background.bg_color = Color("271c29")
	background.border_color = Color("584252")
	background.set_border_width_all(2)
	bar.add_theme_stylebox_override("background", background)
	var fill := StyleBoxFlat.new()
	fill.bg_color = Color("ec535d")
	bar.add_theme_stylebox_override("fill", fill)

	var sprite_rect := get_rect()
	bar.size = sprite_rect.size * HEALTH_BAR_SIZE_FRACTION
	bar.position = Vector2(sprite_rect.end.x - bar.size.x, sprite_rect.position.y + 8.0)
	add_child(bar)
	health_changed.connect(bar.set_value)

# next turn we draw a card
func next_turn() -> void:
	_card_effects.clear()
	_hand.draw_card()

# Choose an attack when the player is in range; otherwise move toward them.
func pick_move() -> bool:
	var map := HexMap.instance()
	var player: PlayerCharacter = null
	for character: MapCharacter in map.get_characters():
		if character is PlayerCharacter and not character.is_dead:
			player = character
			break
	if player == null:
		return false

	# Attacks take priority over movement.
	var attack_options: Array[Dictionary] = []
	for card: Card in _hand.hand:
		if card.get_primary_capability() is not AttackCapability:
			continue
		for cell: Vector2i in card.get_valid_targets(self, map):
			if cell == player.get_tile():
				attack_options.append({"card": card, "cell": cell})

	if not attack_options.is_empty():
		var choice: Dictionary = attack_options.pick_random()
		var chosen_card: Card = choice["card"]
		var chosen_cell: Vector2i = choice["cell"]
		return _play_card_at(chosen_card, chosen_cell)

	# Build a shortest path to a tile adjacent to the player. Mountains and
	# occupied tiles are treated as obstacles.
	var path := _find_path_to_player(player.get_tile(), map)
	if path.size() <= 1:
		return false

	# Use a movement card, when available, to travel as far along that path
	# as the card allows.
	var movement_card: Card = null
	var movement_target := get_tile()
	var furthest_path_index := 0
	for card: Card in _hand.hand:
		if card.get_primary_capability() is not MoveCapability:
			continue
		for cell: Vector2i in card.get_valid_targets(self, map):
			var path_index: int = path.find(cell)
			if path_index > furthest_path_index:
				furthest_path_index = path_index
				movement_card = card
				movement_target = cell

	if movement_card != null:
		return _play_card_at(movement_card, movement_target)

	# No movement card is needed for the basic one-tile approach.
	queue_effect(MoveEffect.new(self, path[1]))
	return true

func _play_card_at(card: Card, target_cell: Vector2i) -> bool:
	var effect := card.build_effect(self, target_cell)
	if effect == null:
		return false
	queue_effect(effect)
	_hand.remove_card(card)
	return true

func _find_path_to_player(player_cell: Vector2i, map: HexMap) -> Array[Vector2i]:
	var start := get_tile()
	var goals: Array[Vector2i] = map.base_layer.get_surrounding_cells(player_cell)
	if goals.has(start):
		return [start]

	var visited: Dictionary = {start: true}
	var previous: Dictionary = {}
	var frontier: Array[Vector2i] = [start]
	var goal_cell := Vector2i(-1, -1)
	var found_goal := false

	while not frontier.is_empty():
		var current: Vector2i = frontier.pop_front()
		if goals.has(current):
			goal_cell = current
			found_goal = true
			break

		for neighbor: Vector2i in map.base_layer.get_surrounding_cells(current):
			if visited.has(neighbor):
				continue
			if map.base_layer.get_cell_source_id(neighbor) == -1 or map.mountain_cells.has(neighbor):
				continue
			var occupant := map.get_character_at(neighbor)
			if occupant != null and occupant != self:
				continue
			visited[neighbor] = true
			previous[neighbor] = current
			frontier.append(neighbor)

	if not found_goal:
		return []

	var path: Array[Vector2i] = []
	var current_cell := goal_cell
	while current_cell != start:
		path.push_front(current_cell)
		var parent_cell: Vector2i = previous[current_cell]
		current_cell = parent_cell
	path.push_front(start)
	return path
