extends Control

signal card_play_requested(card: Card)
signal selection_cancelled

const COST_COLOR := Color(0.55, 0.85, 1.0)
const STATS_COLOR := Color.WHITE
const CARD_SIZE := Vector2(150, 240)
const CARD_SPACING := 70.0
const FAN_ANGLE := 11.0
const FAN_DROP := 6.25
const PEEK := 80.0
const HOVER_LIFT := 40.0
const FLIP_DURATION := 0.55
const DRAG_THRESHOLD := 8.0
const ACTION_GAP := 12.0
const CARD_BACK := preload("res://UI/Card_UI/back_of_card.png")
const CardSounds := preload("res://UI/Card_UI/card_sounds.gd")
const STAGE_ONE_CARDS: Dictionary[String, Texture2D] = {
	"Dash": preload("res://UI/Card_UI/StageOne_Cards/stage1_dash.png"),
	"Fireball": preload("res://UI/Card_UI/StageOne_Cards/stage1_fireball.png"),
	"Ice Blast": preload("res://UI/Card_UI/StageOne_Cards/stage1_iceblast.png"),
	"Mana Blast": preload("res://UI/Card_UI/StageOne_Cards/stage1_manablast.png"),
	"Wind Blast": preload("res://UI/Card_UI/StageOne_Cards/stage1_windblast.png"),
}

@onready var actions: HBoxContainer = $Actions
@onready var card_sounds: CardSounds = $CardSounds
@onready var play_button: Button = $Actions/Cast

var cards: Array[TextureButton] = []
var movements: Dictionary[TextureButton, Tween] = {}
var selected_card: TextureButton
var hovered_card: TextureButton
var card_by_button: Dictionary[TextureButton, Card] = {}
var hand: Hand
var character: MapCharacter
var _preview_anchor := Vector2(0.5, 0.5)
var _grabbed_card: TextureButton
var _grab_start: Vector2
var _grab_offset: Vector2
var _dragging := false

func _ready() -> void:
	add_to_group("card_hand") # Added
	$Actions/Back.pressed.connect(_return_card)
	play_button.pressed.connect(_play_selected)
	resized.connect(_layout)
	_layout()

func setup(p_hand: Hand, p_character: MapCharacter) -> void:
	if is_instance_valid(character) and character.mana_pool.update_mana_ui.is_connected(_update_play_button):
		character.mana_pool.update_mana_ui.disconnect(_update_play_button)
	hand = p_hand
	character = p_character
	character.mana_pool.update_mana_ui.connect(_update_play_button)
	_build_cards()

# Builds the cards
func _build_cards() -> void:
	_clear_grab()
	# remove old cards
	for old in cards:
		if movements.has(old):
			movements[old].kill()
		old.queue_free()
	cards.clear()
	card_by_button.clear()
	movements.clear()
	selected_card = null
	hovered_card = null
	targeting_active = false
	actions.hide()
	
	for card_data in hand.hand:
		if card_data == null:
			continue
		var button := _make_card_button(card_data)
		add_child(button)
		cards.append(button)
		card_by_button[button] = card_data
	_layout()

# creates the card as a button
func _make_card_button(card_data: Card) -> TextureButton:
	var button := TextureButton.new()
	button.set_meta("skip_button_click", true)
	button.texture_normal = _art_for(card_data)
	button.ignore_texture_size = true
	button.stretch_mode = TextureButton.STRETCH_SCALE
	button.size = CARD_SIZE	
	button.pivot_offset = Vector2(CARD_SIZE.x / 2.0, CARD_SIZE.y)
	button.accessibility_name = card_data.get_title()
	button.tooltip_text = _card_tooltip(card_data)
	button.mouse_entered.connect(_on_card_hover.bind(button))
	button.mouse_exited.connect(_on_card_exit.bind(button))
	button.pressed.connect(_select_card.bind(button))
	button.gui_input.connect(_on_card_input.bind(button))
	_add_card_labels(button, card_data)
	return button

# Short rules text makes the changed range and damage profiles discoverable on hover.
func _card_tooltip(card_data: Card) -> String:
	match card_data.get_title():
		"fireball":
			return "3 mana | Range 2\n2 damage to the target tile, 1 damage to adjacent tiles. Requires line of sight."
		"mana blast":
			return "2 mana | Range 2\n2 damage to one tile; +1 damage when the target is adjacent after movement. Requires line of sight."
		"ice blast":
			return "2 mana | Range 4\n1 damage to one tile. Longest-range attack. Requires line of sight."
		"wind blast":
			return "1 mana | Range 3\n1 damage to one tile. Cheap medium-range attack. Requires line of sight."
		"dash":
			return "1 mana | Move up to 2 hexes."
	return card_data.get_title().capitalize()

# grabs the art for the card
func _art_for(card_data: Card) -> Texture2D:
	var key := card_data.get_title().capitalize()
	if not STAGE_ONE_CARDS.has(key):
		push_warning("No card art for: " + key)
		return null
	return STAGE_ONE_CARDS[key]

# updates to play button
# Change: only if caster has enough mana
func _update_play_button() -> void:
	if selected_card == null or not is_instance_valid(character):
		play_button.disabled = true
		return
	var card_data: Card = card_by_button[selected_card]
	# disable the play button if we can't play it
	play_button.disabled = not character.mana_pool.can_play_card(card_data.get_mana_cost()) # Added

# Ask player to choose a tile
# Card is not removed until tiles are chosen
func _play_selected() -> void:
	if selected_card == null:
		return
	if not PlayerStateMachine.instance().get_player_can_place_cards():
		return
	play_button.disabled = true
	# Casting starts the tile-targeting phase. Hide the whole hand so card art
	# cannot cover board tiles or intercept clicks while the player aims.
	set_targeting_active(true)
	card_play_requested.emit(card_by_button[selected_card])


func set_targeting_active(active: bool) -> void:
	targeting_active = active
	if active:
		actions.hide()
	for card: TextureButton in cards:
		card.visible = not active

func _fan_slot(card: TextureButton) -> float:
	return cards.find(card) - (cards.size() - 1) / 2.0


func _card_angle(card: TextureButton) -> float:
	return 0.0 if card == selected_card else _fan_slot(card) * FAN_ANGLE


func _card_position(card: TextureButton) -> Vector2:
	if card == selected_card:
		return _preview_bounds() * _preview_anchor

	var slot := _fan_slot(card)
	var x := (size.x - CARD_SIZE.x) / 2.0 + slot * CARD_SPACING
	var lift := HOVER_LIFT if card == hovered_card else 0.0
	return Vector2(x, size.y - PEEK + absf(slot) * FAN_DROP - lift)


func _layout() -> void:
	for card in cards:
		if movements.has(card):
			movements[card].kill()
		if _dragging and card == _grabbed_card:
			card.position = card.position.clamp(Vector2.ZERO, _preview_bounds())
		else:
			card.position = _card_position(card)
		card.rotation_degrees = _card_angle(card)
		_set_card_flip(0.0, card)

	if selected_card != null:
		_position_actions(selected_card.position)

func _position_actions(card_position: Vector2) -> void:
	var button_size := actions.get_combined_minimum_size()
	var x := card_position.x + (CARD_SIZE.x - button_size.x) / 2.0
	var y := card_position.y + CARD_SIZE.y + ACTION_GAP
	if y + button_size.y > size.y:
		y = card_position.y - button_size.y - ACTION_GAP
	actions.position = Vector2(clampf(x, 0.0, maxf(0.0, size.x - button_size.x)), maxf(0.0, y))

func _preview_bounds() -> Vector2:
	return (size - CARD_SIZE).max(Vector2.ZERO)

func _on_card_input(event: InputEvent, card: TextureButton) -> void:
	if not card_by_button.has(card) or (selected_card != null and selected_card != card):
		return
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		_grabbed_card = card
		_grab_start = event.global_position
		_grab_offset = event.position.clamp(Vector2.ZERO, CARD_SIZE)
		if selected_card == card:
			card.accept_event()

func _input(event: InputEvent) -> void:
	if _grabbed_card == null:
		return
	if event is InputEventMouseMotion:
		if not (event.button_mask & MOUSE_BUTTON_MASK_LEFT):
			_clear_grab()
			return
		if not _dragging:
			if event.position.distance_to(_grab_start) < DRAG_THRESHOLD:
				return
			_begin_drag()
		var motion := make_input_local(event) as InputEventMouseMotion
		_grabbed_card.position = (motion.position - _grab_offset).clamp(Vector2.ZERO, _preview_bounds())
		_position_actions(_grabbed_card.position)
		get_viewport().set_input_as_handled()
	elif event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and not event.pressed:
		if _dragging:
			var release := make_input_local(event) as InputEventMouseButton
			_finish_drag(release.position)
			get_viewport().set_input_as_handled()
		else:
			_clear_grab()

func _begin_drag() -> void:
	_dragging = true
	if selected_card == null:
		_select_card(_grabbed_card, false)
	if movements.has(_grabbed_card):
		movements[_grabbed_card].kill()
	_grabbed_card.rotation_degrees = 0.0
	_set_card_flip(0.0, _grabbed_card)

func _finish_drag(pointer: Vector2) -> void:
	var card := _grabbed_card
	_clear_grab()
	var hand_half_width := ((cards.size() - 1) * CARD_SPACING + CARD_SIZE.x) / 2.0
	if pointer.y >= size.y - PEEK - ACTION_GAP and absf(pointer.x - size.x / 2.0) <= hand_half_width:
		_reorder_card(card, pointer.x)
		_return_card()
		return
	_preview_anchor = card.position / _preview_bounds().max(Vector2.ONE)

func _clear_grab() -> void:
	_grabbed_card = null
	_dragging = false

func _reorder_card(card: TextureButton, drop_x: float) -> void:
	var previous_slot := cards.find(card)
	var slot := roundi((drop_x - size.x / 2.0) / CARD_SPACING + (cards.size() - 1) / 2.0)
	slot = clampi(slot, 0, cards.size() - 1)
	if slot == previous_slot:
		return
	var neighbor := card_by_button[cards[slot]]
	cards.remove_at(previous_slot)
	cards.insert(slot, card)
	var card_data := card_by_button[card]
	hand.hand.erase(card_data)
	var neighbor_slot := hand.hand.find(neighbor)
	hand.hand.insert(neighbor_slot + int(slot > previous_slot), card_data)

# Move the card to a position
func _move_card(card: TextureButton, flip: bool = false) -> void:
	if movements.has(card):
		movements[card].kill()
	var duration := FLIP_DURATION if flip else 0.18
	var movement := create_tween().set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
	movement.tween_property(card, "position", _card_position(card), duration)
	movement.parallel().tween_property(card, "rotation_degrees", _card_angle(card), duration)
	if flip:
		movement.parallel().tween_method(_set_card_flip.bind(card), 0.0, TAU, duration).set_trans(Tween.TRANS_LINEAR)
	movements[card] = movement

# Flip card
func _set_card_flip(angle: float, card: TextureButton) -> void:
	var facing := cos(angle)
	card.scale.x = maxf(absf(facing), 0.01)
	# Selected cards are disabled during the flip, so swap their disabled face.
	card.texture_disabled = CARD_BACK if facing < 0.0 else null

# Hover
func _on_card_hover(card: TextureButton) -> void:
	if selected_card == null:
		hovered_card = card
		_move_card(card)

# Un-hover
func _on_card_exit(card: TextureButton) -> void:
	if hovered_card == card:
		hovered_card = null
		_move_card(card)

# Selecting a card
func _select_card(card: TextureButton, flip: bool = true) -> void:
	if selected_card != null or not card_by_button.has(card):
		return
	card_sounds.play_pull()
	selected_card = card
	move_child(card, -1)
	hovered_card = null
	for hand_card in cards:
		hand_card.disabled = true
		_move_card(hand_card, flip and hand_card == selected_card)
	card.z_index = 1
	_update_play_button()
	actions.show()
	_position_actions(_card_position(card))
	$Actions/Back.grab_focus()

# Puts card back into hand
func _return_card() -> void:
	var card := selected_card
	if card == null:
		return
	_clear_grab()
	card_sounds.play_back()
	selected_card = null
	actions.hide()
	card.z_index = 0
	var slot := cards.find(card)
	if slot + 1 < cards.size():
		move_child(card, cards[slot + 1].get_index())
	_set_card_flip(0.0, card)
	for hand_card in cards:
		hand_card.disabled = false
		_move_card(hand_card)
	
	selection_cancelled.emit() # Added

# Actually removes the card visual
func on_card_played(card: Card) -> void:
	var button: TextureButton = card_by_button.find_key(card)
	if button == null:
		return
		
	## if play is successful, remove the card visual
	_clear_grab()
	selected_card = null
	actions.hide()
	cards.erase(button)
	card_by_button.erase(button)
	if movements.has(button):
		movements[button].kill()
		movements.erase(button)
	
	var fade := create_tween()
	fade.tween_property(button, "modulate:a", 0.0, 0.2)
	fade.tween_callback(button.queue_free)
	
	# re-enable cards in hand, and re-fan
	for hand_card in cards:
		hand_card.disabled = false
		_move_card(hand_card)

# Let the player to cancel selection
func cancel_selection() -> void:
	_return_card()

# Puts mana cost and stats on top of the card art
func _add_card_labels(button: TextureButton, card_data: Card) -> void:
	var cost := _make_label("%d" % card_data.get_mana_cost(), COST_COLOR, 22)
	cost.position = Vector2(0, 4)
	cost.size = Vector2(38, 38)
	button.add_child(cost)
	
	var stats := _make_label(card_data.get_summary(), STATS_COLOR, 15)
	stats.position = Vector2(0, CARD_SIZE.y - 100)
	stats.size = Vector2(CARD_SIZE.x, 56)
	stats.vertical_alignment = VERTICAL_ALIGNMENT_BOTTOM
	button.add_child(stats)

func _make_label(text: String, color: Color, font_size: int) -> Label:
	var label := Label.new()
	label.text = text
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	label.add_theme_font_size_override("font_size", font_size)
	label.add_theme_color_override("font_color", color)
	label.add_theme_color_override("font_outline_color", Color.BLACK)
	label.add_theme_constant_override("outline_size", 4)
	return label
