class_name LevelManager extends Node2D

const STAGE_ONE_CARD_IDS: Array[int] = [1, 2, 3, 4, 5]
const MAX_MANA := 10.0
const STARTING_MANA := 10.0
const MANA_RECHARGE_PER_TURN := 2.0

signal level_completed

@onready var targeting: TargetingController = $TargetingController

@export var levels: Array[LevelData]
@export var intro_cutscene: PackedScene

@onready var hex_map: HexMap = $HexMap
@onready var background_music: AudioStreamPlayer = $BackgroundMusic
@onready var background_art: Sprite2D = $BackgroundArt
@onready var stage_one_backdrop: CanvasLayer = $StageOneBackdrop

var cutscene_layer := CanvasLayer.new()
var player: PlayerCharacter
var hand: Hand # Added: Hand

func _ready() -> void:
	cutscene_layer.layer = 100
	add_child(cutscene_layer)
	visibility_changed.connect(_update_stage_one_backdrop)
	_update_stage_one_backdrop()

func _set_stage_background(index: int) -> void:
	background_art.visible = index != 0
	_update_stage_one_backdrop()

func _update_stage_one_backdrop() -> void:
	stage_one_backdrop.visible = is_visible_in_tree() and not background_art.visible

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
		_generate_level_map(levels[level])

	for i: int in range(level, levels.size()):
		await _run_level(i)

func _run_level(i: int) -> void:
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
	await level_completed
	clear_level()

	var after: Cutscene = await play_cutscene(data.after_cutscene, true)

	if (after != null) and (i + 1 < levels.size()):
		await after.fade_to_black()
		_generate_level_map(i + 1)
		await after.fade_from_black()

	if after != null:
		after.queue_free()


func _generate_level_map(index: int) -> void:
	var data: LevelData = levels[index]
	_set_stage_background(index)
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
	hex_map.generate_map(data.tile_sources, data.tile_coords, reserved)


func clear_level() -> void:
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
	_set_stage_background(index)

	var deck := CardDatabase.create_deck_from_ids(STAGE_ONE_CARD_IDS)
	player = PlayerCharacter.new(deck)
	player.mana_pool = ManaPool.new(
		STARTING_MANA,
		MAX_MANA,
		MANA_RECHARGE_PER_TURN
	)
	hex_map.add_character(player)
	hex_map.place_character(player, data.player_start)
	player.hand.draw_starting_hand() # Added: player draws starting hand at the start of level

	for cell: Vector2i in data.enemy_starts:
		var enemy := EnemyCharacter.new(
			CardDatabase.create_deck_from_ids(data.enemy_deck_ids),
			data.enemy_texture, data.show_enemy_health
		)
		hex_map.add_character(enemy)
		hex_map.place_character(enemy, cell)

	var ward_crystals: Array[WardCrystal] = []
	for cell: Vector2i in data.ward_starts:
		var crystal := WardCrystal.new()
		hex_map.add_character(crystal)
		hex_map.place_character(crystal, cell)
		ward_crystals.append(crystal)

	if data.boss_start.x >= 0 and data.boss_start.y >= 0:
		var empty_boss_deck: Array[Card] = []
		var boss := BossCharacter.new(Deck.new(empty_boss_deck), data.enemy_texture)
		hex_map.add_character(boss)
		hex_map.place_character(boss, data.boss_start)
		boss.set_ward_crystals(ward_crystals)
	
	var hand_ui := get_tree().get_first_node_in_group("card_hand")
	print("hand_ui: ", hand_ui)
	targeting.bind(hand_ui, player)
	
	var battle := BattleController.instance()
	if not battle.level_completed.is_connected(_on_battle_level_completed):
		battle.level_completed.connect(_on_battle_level_completed)
	battle.start_level()


func _on_battle_level_completed() -> void:
	level_completed.emit()
