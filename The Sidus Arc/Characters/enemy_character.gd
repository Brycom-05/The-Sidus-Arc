class_name EnemyCharacter extends MapCharacter

const HEALTH_BAR_SIZE_FRACTION := Vector2(0.42, 0.078)

var _hand: Hand

func _init(p_deck: Deck, sprite_texture: Texture2D = null, show_health: bool = false) -> void:
	super()
	team = Team.ENEMY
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

# FOR TESTING
# picks a random card and applies it
func pick_move() -> bool:
	var options: Array[Dictionary] = []
	for card in _hand.hand:
		for cell in card.get_valid_targets(self, HexMap.instance()):
			options.append({"card": card, "cell": cell})

	if options.is_empty():
		return false
	
	var choice: Dictionary = options.pick_random()
	var card: Card = choice["card"]
	var effect := card.build_effect(self, choice["cell"])
	if effect == null:
		return false
	
	queue_effect(effect)
	_hand.remove_card(card)
	return true

#func pick_move() -> Array[CardEffect]:
	# TODO: AI GOES HERE
	#var selected_card: Card = _hand.pick_random()
	
	#for effect: CardCapability in selected_card.get_capabilities():
		#_card_effects.push_back(effect.create_effect(_tile, _tile + Vector2i(0, -2)))
   # return _card_effects
