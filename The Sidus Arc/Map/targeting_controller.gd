class_name TargetingController extends Node

const VALID_COLOR := Color(1.0, 1.0, 1.0, 0.45)
const INVALID_COLOR := Color(1.0, 0.2, 0.2, 0.45)
const MOVE_VALID_COLOR := Color(0.12, 0.62, 1.0, 0.48)

var hand_ui: Control
var player: PlayerCharacter
var hand: Hand
var pending_card: Card
var _free_move_targeting := false
var valid_targets: Array[Vector2i] = []
var _hover_cell := Vector2i(-1, -1)

func _ready() -> void:
	# grab signals from hand_ui
	# when card is played, update hand and end targeting
	CardController.instance().card_played.connect(_on_card_played)

# Called by level once hand UI and player exist
func bind(p_hand_ui: Control, p_player: PlayerCharacter) -> void:
	hand_ui = p_hand_ui
	player = p_player
	hand = p_player.hand
	# on card play, begin targeting
	if not hand_ui.card_play_requested.is_connected(_begin_targeting):
		hand_ui.card_play_requested.connect(_begin_targeting)
	# on selection cancellation, clear targeting
	if not hand_ui.selection_cancelled.is_connected(_clear_targeting):
		hand_ui.selection_cancelled.connect(_clear_targeting)
	var ui := UIController.instance()
	if not ui.free_move_requested.is_connected(_begin_free_move_targeting):
		ui.free_move_requested.connect(_begin_free_move_targeting)
	if not ui.cancel_targeting_requested.is_connected(_cancel_active_targeting):
		ui.cancel_targeting_requested.connect(_cancel_active_targeting)

# begin targeting
func _begin_targeting(card: Card) -> void:
	if _free_move_targeting or card == null or not is_instance_valid(player):
		return
	if not PlayerStateMachine.instance().get_player_can_place_cards():
		return
	print("begin targeting")
	pending_card = card
	UIController.instance().set_card_targeting_active(true)
	valid_targets = card.get_valid_targets(player, HexMap.instance())
	
	# if no valid targets, cancel and return card to hand
	if valid_targets.is_empty():
		hand_ui.cancel_selection()
		return
	HexMap.instance().set_range_cells(valid_targets)
	if is_instance_valid(hand_ui) and hand_ui.has_method("set_targeting_active"):
		hand_ui.call("set_targeting_active", true)
	_hover_cell = Vector2i(-1, -1)

# Update hover marker when cursor moves to a new tile
func _process(_delta: float) -> void:
	if pending_card == null and not _free_move_targeting:
		return
	var cell := HexMap.instance().cell_under_mouse()
	if cell == _hover_cell:
		return
	_hover_cell = cell
	if _free_move_targeting:
		_update_free_move_hover(cell)
	else:
		_update_hover(cell)

## Begin targeting for the player's universal one-hex move.
func _begin_free_move_targeting() -> void:
	if not is_instance_valid(player) or pending_card != null or _free_move_targeting:
		UIController.instance().set_free_move_selection_active(false)
		return
	var state := PlayerStateMachine.instance()
	if not state.get_player_can_place_cards() or not state.can_use_free_move():
		UIController.instance().set_free_move_selection_active(false)
		return
	var map := HexMap.instance()
	var possible_targets: Array[Vector2i] = []
	for cell: Vector2i in map.get_cells_in_range(player.get_tile(), 1, true):
		if map.can_place_character(player, cell):
			possible_targets.append(cell)
	if possible_targets.is_empty():
		UIController.instance().set_free_move_selection_active(false)
		return
	# A card may be selected but not yet targeting; return it only after
	# confirming that at least one legal movement destination exists.
	if is_instance_valid(hand_ui) and hand_ui.has_method("cancel_selection"):
		hand_ui.cancel_selection()
	valid_targets = possible_targets
	_free_move_targeting = true
	_hover_cell = Vector2i(-1, -1)
	if is_instance_valid(hand_ui) and hand_ui.has_method("set_targeting_active"):
		hand_ui.call("set_targeting_active", true)
	map.set_range_cells(valid_targets, HexMap.MOVE_RANGE_COLOR)


func _update_free_move_hover(cell: Vector2i) -> void:
	var map := HexMap.instance()
	if map.base_layer.get_cell_source_id(cell) == -1:
		map.clear_hover()
		return
	var colors: Dictionary[Vector2i, Color] = {}
	colors[cell] = MOVE_VALID_COLOR if cell in valid_targets else INVALID_COLOR
	map.set_hover_cells(colors)


func _cancel_active_targeting() -> void:
	if _free_move_targeting:
		_finish_free_move_targeting()
	elif pending_card != null and is_instance_valid(hand_ui):
		hand_ui.cancel_selection()


func _finish_free_move_targeting() -> void:
	_free_move_targeting = false
	valid_targets.clear()
	_hover_cell = Vector2i(-1, -1)
	var map := HexMap.instance()
	map.clear_range()
	map.clear_hover()
	if is_instance_valid(hand_ui) and hand_ui.has_method("set_targeting_active"):
		hand_ui.call("set_targeting_active", false)
	UIController.instance().set_card_targeting_active(false)
	UIController.instance().set_free_move_selection_active(false)


# set the updated color of the cell
func _update_hover(cell: Vector2i) -> void:
	var map := HexMap.instance()
	if map.base_layer.get_cell_source_id(cell) == -1:
		map.clear_hover()
		return
	var center_valid := cell in valid_targets
	var colors: Dictionary[Vector2i, Color] = {}
	# Updating colors for targeting with radii
	for footprint_cell in map.get_footprint(cell, pending_card.get_area_radius()):
		if not center_valid or map.mountain_cells.has(footprint_cell):
			colors[footprint_cell] = INVALID_COLOR
		else:
			colors[footprint_cell] = VALID_COLOR
	map.set_hover_cells(colors)

# handle other key presses and mouse clicks
func _unhandled_input(event: InputEvent) -> void:
	if pending_card == null and not _free_move_targeting:
		return
	# Clicking an invalid square leaves targeting active so the player can retry.
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		var cell := HexMap.instance().cell_under_mouse()
		if _free_move_targeting:
			if cell in valid_targets and PlayerStateMachine.instance().consume_free_move():
				player.queue_effect(MoveEffect.new(player, cell))
				HexMap.instance().refresh_player_action_indicators(player)
				_finish_free_move_targeting()
				get_viewport().set_input_as_handled()
		elif CardController.instance().play_card(pending_card, player, hand, cell):
			get_viewport().set_input_as_handled()
	if event.is_action_pressed("ui_cancel"):
		if _free_move_targeting:
			_finish_free_move_targeting()
		else:
			hand_ui.cancel_selection()
		return

# after card is played
func _on_card_played(card: Card) -> void:
	hand_ui.on_card_played(card)
	_clear_targeting()

# clear targeting
func _clear_targeting() -> void:
	pending_card = null
	valid_targets.clear()
	_hover_cell = Vector2i(-1, -1)
	var map := HexMap.instance()
	map.clear_range()
	map.clear_hover()
	if is_instance_valid(hand_ui) and hand_ui.has_method("set_targeting_active"):
		hand_ui.call("set_targeting_active", false)
	UIController.instance().set_card_targeting_active(false)
