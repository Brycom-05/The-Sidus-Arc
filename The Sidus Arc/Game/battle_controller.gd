class_name BattleController extends RefCounted

static var _instance: BattleController = null

signal level_completed

var _resolving := false

var resolution_card_effects: Array[CharacterEffectTuple] = []

class CharacterEffectTuple:
	var character: MapCharacter
	var effect: CardEffect
	
	func _init(p_character: MapCharacter, p_effect: CardEffect) -> void:
		character = p_character
		effect = p_effect

static func instance() -> BattleController:
	if _instance == null:
		printerr("Singleton not created yet.")
	return _instance

static func instantiate() -> void:
	_instance = BattleController.new()
	UIController.instance().player_ends_plan_phase.connect(_instance.continue_turn)
	UIController.instance().card_effect_animation_ended.connect(_instance.play_next_card_effect) # Added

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
		print("Level won")
		level_completed.emit()
		return
	if status == -1:
		print("Level lost")
		return
	
	next_turn()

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

## Both mages attempt their committed movements. Card effects scheduled to impact 
## that round are resolved using the resulting positions. Damage is calculated and applied simultaneously.
func resolution_phase() -> void:
	if _resolving:
		return
	#UIController.instance().card_effect_animation_ended.connect(play_next_card_effect)
	resolution_card_effects.clear()
	# Resolve movement before damage so a character can dodge a telegraphed attack.
	for character: MapCharacter in HexMap.instance().get_characters():
		var card_effects: Array[CardEffect] = character.get_card_effects()
		for effect: CardEffect in card_effects:
			if effect is not MoveEffect:
				continue
			resolution_card_effects.push_back(CharacterEffectTuple.new(
				character, effect
			))
	
	# Resolve attacks and other non-movement effects after all movement intents.
	for character: MapCharacter in HexMap.instance().get_characters():
		var card_effects: Array[CardEffect] = character.get_card_effects()
		for effect: CardEffect in card_effects:
			if effect is MoveEffect:
				continue
			resolution_card_effects.push_back(CharacterEffectTuple.new(
				character, effect
			))
	
	_resolving = true	
	play_next_card_effect()

func play_next_card_effect() -> void:
	if not _resolving:
		return
		
	if resolution_card_effects.is_empty():
		_resolving = false
		end_turn()
		return
		
	var next_effect: CharacterEffectTuple = resolution_card_effects.pop_front()
	# Effects may be asynchronous: finish movement/projectile/impact animation
	# before signaling the queue to start the next effect.
	await next_effect.effect.apply()
	#CardController.instance().execute_card_effect(next_effect.character, next_effect.effect)
	UIController.instance().play_effect(next_effect.effect)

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
