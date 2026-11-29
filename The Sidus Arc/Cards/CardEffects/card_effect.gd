class_name CardEffect extends RefCounted

# Get the affected tiles
func get_affected_cells() -> Array[Vector2i]:
	return []

# Changes the game state. Effects may wait for their animation.
func apply() -> void:
	pass
