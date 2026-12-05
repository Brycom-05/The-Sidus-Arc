class_name UIController extends Node2D

static var _instance: UIController = null

@onready var player_stats_ui: PlayerStatsUI = $PlayerUI/Bars
@onready var main_camera: Camera2D = $MainCamera
@onready var card_hand_layer: CanvasLayer = $CardHand
@onready var player_ui_layer: CanvasLayer = $PlayerUI
@onready var end_turn_layer: CanvasLayer = $EndTurn
@onready var tutorial_button_layer: CanvasLayer = $TutorialButton
@onready var battle_settings: CanvasLayer = $BattleSettings
@onready var _free_move_button: TextureButton = $EndTurn/FreeMoveButton
@onready var _free_move_status: Label = $EndTurn/FreeMoveButton/Status

var _mana_pool: ManaPool
var _player_character: PlayerCharacter

# signals for game-logic to wait on
signal player_ends_plan_phase
signal free_move_requested
signal cancel_targeting_requested

var _card_targeting_active := false
var _free_move_selection_active := false
var _active_stage := -1

static func instance() -> UIController:
	if _instance == null:
		printerr("Singleton not created yet.")
	return _instance

func _ready() -> void:
	_instance = self
	visibility_changed.connect(_sync_visibility)
	$Tutorial.visibility_changed.connect(_sync_settings_visibility)
	_refresh_free_move_button()
	_sync_visibility()


func _on_free_move_button_pressed() -> void:
	var state := PlayerStateMachine.instance()
	if not state.get_player_can_place_cards() or not state.can_use_free_move():
		return
	if _card_targeting_active or _free_move_selection_active:
		return
	_free_move_selection_active = true
	_refresh_free_move_button()
	free_move_requested.emit()


## Called by TargetingController while a card or free-move target is being selected.
func set_card_targeting_active(active: bool) -> void:
	_card_targeting_active = active
	_refresh_free_move_button()


func set_free_move_selection_active(active: bool) -> void:
	_free_move_selection_active = active
	_refresh_free_move_button()


## Refresh after turn changes, phase changes, or consuming/canceling the free move.
func refresh_free_move_button() -> void:
	_refresh_free_move_button()


func _refresh_free_move_button() -> void:
	if not is_instance_valid(_free_move_button):
		return
	var state := PlayerStateMachine.instance()
	var available: bool = state.can_use_free_move()
	var planning: bool = state.get_player_can_place_cards()
	_free_move_button.disabled = (not planning or not available or _card_targeting_active or _free_move_selection_active)
	_free_move_button.self_modulate.a = 0.5 if _free_move_button.disabled else 1.0
	_free_move_status.text = "Choose Tile" if _free_move_selection_active else ("" if available else "Moved")


func _sync_visibility() -> void:
	card_hand_layer.visible = visible
	player_ui_layer.visible = visible
	end_turn_layer.visible = visible
	tutorial_button_layer.visible = visible and _active_stage == 0
	_sync_settings_visibility()
	main_camera.enabled = visible
	main_camera.set_process(visible)
	if visible:
		main_camera.make_current()


func set_active_stage(index: int) -> void:
	_active_stage = index
	tutorial_button_layer.visible = visible and index == 0
	if index != 0 and $Tutorial.visible:
		$Tutorial.end_tutorial()
	_sync_settings_visibility()


func _sync_settings_visibility() -> void:
	battle_settings.visible = visible and _active_stage >= 0 and not $Tutorial.visible


func show_player_hand(player: PlayerCharacter) -> void:
	$CardHand/Hand.setup(player.hand, player)
	if is_instance_valid(_player_character) and _player_character.health_changed.is_connected(_update_health_bar):
		_player_character.health_changed.disconnect(_update_health_bar)
	if _mana_pool != null and _mana_pool.update_mana_ui.is_connected(_update_mana_bar):
		_mana_pool.update_mana_ui.disconnect(_update_mana_bar)
	_player_character = player
	_player_character.health_changed.connect(_update_health_bar)
	_mana_pool = player.mana_pool
	_mana_pool.update_mana_ui.connect(_update_mana_bar)
	_update_health_bar()
	_update_mana_bar()

func _update_health_bar() -> void:
	if is_instance_valid(_player_character):
		player_stats_ui.set_health(_player_character.hp, _player_character.max_hp)

func _update_mana_bar() -> void:
	if _mana_pool != null:
		player_stats_ui.set_mana(_mana_pool.get_mana(), _mana_pool.get_max_mana())

func _on_end_turn_button_pressed() -> void:
	if PlayerStateMachine.instance().get_player_can_place_cards():
		$CardHand/Hand.cancel_selection() # turn off card targeting at end turn
		cancel_targeting_requested.emit() # also cancel universal movement targeting
		print("Emit")
		player_ends_plan_phase.emit()

func _on_tutorial_button_start_tutorial() -> void:
	$Tutorial.start_tutorial()
