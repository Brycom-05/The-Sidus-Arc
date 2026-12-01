class_name PlayerStateMachine extends RefCounted

static var _instance: PlayerStateMachine = PlayerStateMachine.new()

var _can_place_cards: bool = false
var _free_move_used: bool = false

static func instance() -> PlayerStateMachine:
	if _instance == null:
		printerr("Singleton not created yet.")
	return _instance

func set_player_can_place_cards(can_place_cards: bool) -> void:
	_can_place_cards = can_place_cards
	# TODO: Call function on ui to start player plan phase

func get_player_can_place_cards() -> bool:
	return _can_place_cards


## Reset the universal movement action at the start of each player turn.
func reset_free_move() -> void:
	_free_move_used = false

## Whether the player still has their one free adjacent move this turn.
func can_use_free_move() -> bool:
	return not _free_move_used

## Consume the free move only after a valid destination has been selected.
func consume_free_move() -> bool:
	if _free_move_used or not _can_place_cards:
		return false
	_free_move_used = true
	return true
