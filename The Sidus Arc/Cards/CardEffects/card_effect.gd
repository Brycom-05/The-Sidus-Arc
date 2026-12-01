class_name CardEffect extends RefCounted

# Get the affected tiles
func get_affected_cells() -> Array[Vector2i]:
	return []

# Changes the game state. This base method remains a coroutine so callers
# holding an effect as CardEffect can safely await asynchronous overrides.
func apply() -> void:
	var scene_tree := Engine.get_main_loop() as SceneTree
	if scene_tree != null:
		await scene_tree.process_frame
