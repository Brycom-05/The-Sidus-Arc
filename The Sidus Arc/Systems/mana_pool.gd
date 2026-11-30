class_name ManaPool extends RefCounted

signal update_mana_ui

var _mana_pool: float = 0.0
var _max_mana: float = 10.0
var _recharge_rate: float = 2.0

# Initialize with current mana, maximum mana, and per-turn regeneration.
func _init(starting_mana: float, maximum_mana: float = 10.0, recharge_rate: float = 2.0) -> void:
	_max_mana = maxf(maximum_mana, 0.0)
	_recharge_rate = maxf(recharge_rate, 0.0)
	_mana_pool = clampf(starting_mana, 0.0, _max_mana)

func get_mana() -> float:
	return _mana_pool

func get_max_mana() -> float:
	return _max_mana

# When a card is played, deplete mana.
func deplete_mana(mana_cost: float) -> void:
	if can_play_card(mana_cost):
		_mana_pool = maxf(_mana_pool - mana_cost, 0.0)
		update_mana_ui.emit()

# Determines if a card can be played.
func can_play_card(mana_cost: float) -> bool:
	return mana_cost >= 0.0 and mana_cost <= _mana_pool

# Restore mana at the start of a turn, up to the maximum.
func recharge_mana() -> void:
	var previous_mana := _mana_pool
	_mana_pool = minf(_mana_pool + _recharge_rate, _max_mana)
	if not is_equal_approx(previous_mana, _mana_pool):
		update_mana_ui.emit()

# Allows callers to request a UI refresh after other mana changes.
func mana_changed() -> void:
	update_mana_ui.emit()
