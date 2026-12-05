class_name LevelManager extends Node2D

const STAGE_ONE_CARD_IDS: Array[int] = [1, 2, 3, 4, 5]
const MAX_MANA := 10.0
const STARTING_MANA := 0.0
const MANA_RECHARGE_PER_TURN := 2.0
const BACKDROP_COVER_ZOOM := 1.04
const FINAL_STAGE_INDEX := 2

signal game_finished(won: bool)

@onready var targeting: TargetingController = $TargetingController

@export var levels: Array[LevelData]
@export var intro_cutscene: PackedScene

@onready var hex_map: HexMap = $HexMap
@onready var background_music: AudioStreamPlayer = $BackgroundMusic
@onready var background_art: Sprite2D = $BackgroundArt
@onready var backdrop: CanvasLayer = $Backdrop
@onready var backdrop_fill: ColorRect = $Backdrop/Fill
@onready var backdrop_art: TextureRect = $Backdrop/Fill/Art

var cutscene_layer := CanvasLayer.new()
var player: PlayerCharacter
var hand: Hand # Added: Hand
var _backdrop_cover := false
var _stage_three_boss: BossCharacter
var _boss_cheat_keys: Dictionary[Key, bool] = {}

const PLAYER_CHARACTER_SCENE: PackedScene = preload("res://Characters/PlayerCharacter.tscn")
# Enemy Character Scenes
const WOLF_ENEMY_SCENE: PackedScene = preload("res://Characters/Enemies/WolfEnemyCharacter.tscn")

func _ready() -> void:
	cutscene_layer.layer = 100
	add_child(cutscene_layer)
	visibility_changed.connect(_sync_background_visibility)
	backdrop_fill.resized.connect(_fit_backdrop)
	if not levels.is_empty():
		_set_backdrop(levels[0])

func _input(event: InputEvent) -> void:
	if not is_instance_valid(_stage_three_boss) or _stage_three_boss.is_dead:
		return
	if not (event is InputEventKey):
		return
	var key: Key = event.keycode if event.keycode != KEY_NONE else event.physical_keycode
	if key == KEY_SHIFT or not event.shift_pressed:
		_boss_cheat_keys.clear()
		return
	if not event.pressed or event.is_echo():
		return

	if key in [KEY_SLASH, KEY_QUESTION] or event.unicode == KEY_QUESTION:
		_boss_cheat_keys[KEY_QUESTION] = true
	elif key in [KEY_MINUS, KEY_UNDERSCORE] or event.unicode == KEY_UNDERSCORE:
		_boss_cheat_keys[KEY_UNDERSCORE] = true
	else:
		return

	get_viewport().set_input_as_handled()
	if _boss_cheat_keys.size() == 2:
		_boss_cheat_keys.clear()
		BattleController.instance().defeat_boss_with_cheat(_stage_three_boss)

func play_cutscene(scene: PackedScene, keep_open: bool = false) -> Cutscene:
	if scene == null:
		return null
	var cutscene: Cutscene = scene.instantiate()
	cutscene_layer.add_child(cutscene)
	await cutscene.finished
	if keep_open:
		return cutscene 
	cutscene.queue_free()
	return null

func start_level(level: int) -> void:
	clear_level()
	player = null
	if level < 0 or level >= levels.size():
		return
	if level > 0 or intro_cutscene == null:
		_generate_level_map(level)

	for i: int in range(level, levels.size()):
		var won := await _run_level(i)
		if not won:
			background_music.stop()
			game_finished.emit(false)
			return
	background_music.stop()
	game_finished.emit(true)

func _run_level(i: int) -> bool:
	var data: LevelData = levels[i]
	if data.background_music != null:
		background_music.stop()
		background_music.stream = data.background_music
		background_music.play()
		
	if i == 0:
		var intro: Cutscene = await play_cutscene(intro_cutscene, true)
		if intro != null:
			await intro.fade_to_black()
			_generate_level_map(i)
			await intro.fade_from_black()
			intro.queue_free()
	await play_cutscene(data.before_cutscene)

	load_level(i)
	var won: bool = await BattleController.instance().battle_finished
	await hex_map.wait_for_death_animations()
	clear_level()
	if not won:
		return false

	var after: Cutscene = await play_cutscene(data.after_cutscene, true)

	if i + 1 < levels.size():
		if after != null:
			await after.fade_to_black()
		_generate_level_map(i + 1)
		if after != null:
			await after.fade_from_black()

	if after != null:
		after.queue_free()
	return true


func _sync_background_visibility() -> void:
	var has_backdrop := backdrop_art.texture != null
	backdrop.visible = has_backdrop and is_visible_in_tree()
	background_art.visible = not has_backdrop


func _set_backdrop(data: LevelData) -> void:
	backdrop_art.texture = data.backdrop_texture
	backdrop_fill.color = data.backdrop_color
	_backdrop_cover = data.backdrop_cover
	_fit_backdrop()
	_sync_background_visibility()


func _fit_backdrop() -> void:
	var area := backdrop_fill.size
	if not _backdrop_cover or backdrop_art.texture == null:
		backdrop_art.position = Vector2.ZERO
		backdrop_art.size = area
		return

	var image_size := backdrop_art.texture.get_size()
	var cover_scale := maxf(area.x / image_size.x, area.y / image_size.y)
	backdrop_art.size = image_size * cover_scale * BACKDROP_COVER_ZOOM
	# Center the horizontal crop and keep the mountain tops in view.
	backdrop_art.position = Vector2((area.x - backdrop_art.size.x) * 0.5, 0.0)


func _generate_level_map(index: int) -> void:
	var data: LevelData = levels[index]
	_set_backdrop(data)
	var reserved: Array[Vector2i] = [data.player_start]
	reserved.append_array(data.enemy_starts)
	if data.boss_start.x >= 0 and data.boss_start.y >= 0:
		reserved.append(data.boss_start)
		# Keep the boss's immediate neighborhood free of random mountains.
		# This prevents the boss from spawning boxed in or with its sprite/
		# attack lanes pressed directly against an obstacle.
		for neighbor: Vector2i in hex_map.base_layer.get_surrounding_cells(data.boss_start):
			if not reserved.has(neighbor):
				reserved.append(neighbor)
	reserved.append_array(data.ward_starts)
	reserved.append_array(data.tile_source_overrides.keys())
	hex_map.generate_map(
		data.tile_sources, data.tile_coords, reserved, data.has_mountains,
		data.tile_source_overrides, data.obstacle_tile_sources, data.obstacle_textures
	)


func clear_level() -> void:
	_stage_three_boss = null
	_boss_cheat_keys.clear()
	UIController.instance().set_active_stage(-1)
	hex_map.clear_enemy_moves()
	hex_map.clear_player_action_indicators()
	hex_map.clear_range()
	hex_map.clear_hover()
	for character: MapCharacter in hex_map.get_characters().duplicate():
		hex_map.remove_character(character)
		character.queue_free()


func load_level(index: int) -> void:
	print("load level")
	var data: LevelData = levels[index]

	var deck := CardDatabase.create_deck_from_ids(STAGE_ONE_CARD_IDS)
	player = PLAYER_CHARACTER_SCENE.instantiate() as PlayerCharacter
	player.setup(deck)
	player.mana_pool = ManaPool.new(
		STARTING_MANA,
		MAX_MANA,
		MANA_RECHARGE_PER_TURN
	)
	hex_map.add_character(player)
	player.animated_sprite.offset = data.player_sprite_offset
	hex_map.place_character(player, data.player_start)
	player.hand.draw_starting_hand() # Added: player draws starting hand at the start of level

	for cell: Vector2i in data.enemy_starts:
		var enemy_deck := CardDatabase.create_deck_from_ids(data.enemy_deck_ids)
		var enemy: EnemyCharacter
		if index == 0:
			enemy = WOLF_ENEMY_SCENE.instantiate() as EnemyCharacter
			enemy.setup(enemy_deck)
		else:
			enemy = EnemyCharacter.new(enemy_deck, data.enemy_texture, data.enemy_sprite_offset)
		hex_map.add_character(enemy)
		hex_map.place_character(enemy, cell)

	var ward_crystals: Array[WardCrystal] = []
	for cell: Vector2i in data.ward_starts:
		var crystal := WardCrystal.new(data.ward_texture, data.ward_flip_h, Vector2(1, -256))
		hex_map.add_character(crystal)
		hex_map.place_character(crystal, cell)
		ward_crystals.append(crystal)

	if data.boss_start.x >= 0 and data.boss_start.y >= 0:
		var empty_boss_deck: Array[Card] = []
		var boss := BossCharacter.new(Deck.new(empty_boss_deck), data.enemy_texture, data.boss_texture, data.enemy_sprite_offset)
		hex_map.add_character(boss)
		hex_map.place_character(boss, data.boss_start)
		player.animated_sprite.flip_h = boss.global_position.x < player.global_position.x
		boss.set_ward_crystals(ward_crystals)
		if index == FINAL_STAGE_INDEX:
			_stage_three_boss = boss
	
	var hand_ui := get_tree().get_first_node_in_group("card_hand")
	print("hand_ui: ", hand_ui)
	targeting.bind(hand_ui, player)
	
	UIController.instance().set_active_stage(index)
	BattleController.instance().start_level()
