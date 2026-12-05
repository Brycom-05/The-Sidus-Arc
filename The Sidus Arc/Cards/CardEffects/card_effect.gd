class_name CardEffect extends RefCounted

var cast_sound: AudioStream

# Get the affected tiles
func get_affected_cells() -> Array[Vector2i]:
	return []

# Changes the game state. This base method remains a coroutine so callers
# holding an effect as CardEffect can safely await asynchronous overrides.
func apply(_spell_audio: AudioStreamPlayer = null) -> void:
	var scene_tree := Engine.get_main_loop() as SceneTree
	if scene_tree != null:
		await scene_tree.process_frame


func _play_cast_sound(spell_audio: AudioStreamPlayer) -> void:
	if cast_sound == null or spell_audio == null:
		return
	spell_audio.stream = cast_sound
	spell_audio.play()
