class_name LevelData extends Resource

@export var level_name: String
@export var player_start: Vector2i
@export var enemy_starts: Array[Vector2i]
@export var enemy_deck_ids: Array[int]
@export var enemy_texture: Texture2D
@export var enemy_sprite_offset := Vector2.ZERO
@export var boss_start: Vector2i = Vector2i(-1, -1)
@export var boss_texture: Texture2D
@export var ward_starts: Array[Vector2i] = []
@export var ward_texture: Texture2D
@export var ward_flip_h := false
@export var background_music: AudioStream
@export var tile_sources: Array[int] = [0]
@export var obstacle_textures: Array[Texture2D]
@export var tile_coords: Array[Vector2i] = [Vector2i(0, 0)]
@export var obstacle_tile_sources: Array[int] = []
## Overrides a cell with the first atlas tile of the given source.
@export var tile_source_overrides: Dictionary[Vector2i, int] = {}
@export var has_mountains := true
@export var before_cutscene: PackedScene
@export var after_cutscene: PackedScene
