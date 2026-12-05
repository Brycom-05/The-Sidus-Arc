class_name BattleController extends RefCounted

static var _instance: BattleController = null

signal battle_finished(won: bool)

var _resolving := false
var _spell_audio: AudioStreamPlayer
var _pending_boss_defeat: BossCharacter

static func instance() -> BattleController:
	if _instance == null:
		printerr("Singleton not created yet.")
	return _instance

static func instantiate(spell_audio: AudioStreamPlayer) -> void:
	_instance = BattleController.new()
	_instance._spell_audio = spell_audio
	UIController.instance().player_ends_plan_phase.connect(_instance.continue_turn)

# Call after characters are placed and player's starting hand is dealt
func start_level() -> void:
	TurnManager.instance().reset()
	next_turn()

func next_turn() -> void:
	_begin_turn(true)
	
# Moved reveal phase and phase start
# 1. Clear last turn's queue
# 2. Draw
# 3. Recharge mana
# 4. Reveal and start planning
func _begin_turn(draw: bool) -> void:
	TurnManager.instance().next_turn()
	PlayerStateMachine.instance().reset_free_move()
	var player := _get_player()
	if player == null:
		printerr("No player character on the map")
		return
	
	for character: MapCharacter in HexMap.instance().get_characters():
		if draw:
			character.next_turn()
		else:
			character.clear_card_effects()
	
	if draw:
		player.mana_pool.recharge_mana()
	HexMap.instance().clear_player_action_indicators()
	UIController.instance().show_player_hand(player)
	reveal_phase()
	plan_phase_start()
	print("Starting turn ", TurnManager.instance().get_turn())

# Get the player character
func _get_player() -> PlayerCharacter:
	for character: MapCharacter in HexMap.instance().get_characters():
		if character is PlayerCharacter:
			return character
	return null

func continue_turn() -> void:
	print("Continuing")
	plan_phase_end()
	resolution_phase()

func end_turn() -> void:
	var status: int = cleanup_phase()
	
	if status == 1:
		_complete_level()
		return
	if status == -1:
		print("Level lost")
		battle_finished.emit(false)
		return
	
	next_turn()

func defeat_boss_with_cheat(boss: BossCharacter) -> void:
	if _resolving:
		_pending_boss_defeat = boss
		return
	_defeat_boss(boss)


func _defeat_boss(boss: BossCharacter) -> void:
	plan_phase_end()
	boss.take_damage(boss.hp)
	_complete_level()


func _complete_level() -> void:
	print("Level won")
	battle_finished.emit(true)

##  The AI's committed card, destination, and any target tile are shown to the player.
func reveal_phase() -> void:
	var card_effects: Array[CardEffect] = []
	# TODO: Potentially priority system for AI's if they depend on one another
	for character: MapCharacter in HexMap.instance().get_characters().duplicate():
		if character is EnemyCharacter:
			(character as EnemyCharacter).pick_move()
		#var enemy_character: EnemyCharacter = character
		#card_effects.append_array(enemy_character.pick_move())
	
	HexMap.instance().reveal_enemy_moves()

## The player chooses a movement destination or one card from their hand. 
## Cards that need a target require the player to select a tile. 
## The player confirms the action before resolution begins.
func plan_phase_start() -> void:
	# TODO: Refresh player cards here
	PlayerStateMachine.instance().set_player_can_place_cards(true)
	UIController.instance().refresh_free_move_button()

func plan_phase_end() -> void:
	# TODO: Get moves here
	PlayerStateMachine.instance().set_player_can_place_cards(false)
	UIController.instance().refresh_free_move_button()

## Resolve committed movements before attacks. Finish each cast's animation and sound before the next cast.
func resolution_phase() -> void:
	if _resolving:
		return
	_resolving = true
	var ordered_effects: Array[CardEffect] = []
	var other_effects: Array[CardEffect] = []
	# Resolve movement before damage so a character can dodge a telegraphed attack.
	for character: MapCharacter in HexMap.instance().get_characters():
		for effect: CardEffect in character.get_card_effects():
			if effect is MoveEffect:
				ordered_effects.append(effect)
			else:
				other_effects.append(effect)
	ordered_effects.append_array(other_effects)

	for effect in ordered_effects:
		await effect.apply(_spell_audio)
		if _spell_audio.playing:
			await _spell_audio.finished
		if _get_player() == null:
			break
		if is_instance_valid(_pending_boss_defeat) and not _pending_boss_defeat.is_dead:
			break

	_resolving = false
	var boss := _pending_boss_defeat
	_pending_boss_defeat = null
	if is_instance_valid(boss) and not boss.is_dead and _get_player() != null:
		_defeat_boss(boss)
	else:
		end_turn()

## The game checks for victory or defeat, discards played cards, 
## draws replacements when possible, updates the round counter, and generates the AI's next intent.
## Returns 0 to continue, 1 for win, -1 for loss
func cleanup_phase() -> int:
	var player := _get_player()
	# if the player is dead, announce loss
	if player == null or player.is_dead:
		return -1
	for character: MapCharacter in HexMap.instance().get_characters():
		if character.team == MapCharacter.Team.ENEMY:
			return 0
	return 1
