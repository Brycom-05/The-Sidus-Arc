class_name UIController extends Node2D

static var _instance: UIController = null

const BattleCamera := preload("res://UI/Camera/main_camera.gd")

@onready var hp_bar: TextureProgressBar = $PlayerUI/Bars/HP
@onready var mana_bar: TextureProgressBar = $PlayerUI/Bars/Mana
@onready var main_camera: BattleCamera = $MainCamera
@onready var card_hand_layer: CanvasLayer = $CardHand
@onready var player_ui_layer: CanvasLayer = $PlayerUI
@onready var end_turn_layer: CanvasLayer = $EndTurn

var _player: PlayerCharacter
var _mana_pool: ManaPool
var _player_character: PlayerCharacter

# signals for game-logic to wait on
signal player_ends_plan_phase
signal card_effect_animation_ended
signal free_move_requested
signal cancel_targeting_requested

var _free_move_button: Button
var _card_targeting_active := false
var _free_move_selection_active := false

static func instance() -> UIController:
	if _instance == null:
		printerr("Singleton not created yet.")
	return _instance

func _ready() -> void:
	_instance = self
	visibility_changed.connect(_sync_visibility)
	_create_free_move_button()
	_sync_visibility()



func _create_free_move_button() -> void:
	_free_move_button = Button.new()
	_free_move_button.name = "FreeMoveButton"
	_free_move_button.text = "Free Step"
	_free_move_button.tooltip_text = "Blue M = movement destination; gold numbered tiles = attacks per tile. Move one adjacent hex once per turn without spending a card."
	_free_move_button.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
	_free_move_button.anchor_left = 1.0
	_free_move_button.anchor_top = 1.0
	_free_move_button.anchor_right = 1.0
	_free_move_button.anchor_bottom = 1.0
	_free_move_button.offset_left = -350.0
	_free_move_button.offset_top = -92.0
	_free_move_button.offset_right = -230.0
	_free_move_button.offset_bottom = -32.0
	_free_move_button.add_theme_font_size_override("font_size", 16)
	$EndTurn.add_child(_free_move_button)
	_free_move_button.pressed.connect(_on_free_move_button_pressed)
	_refresh_free_move_button()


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
	_free_move_button.text = "Choose Tile" if _free_move_selection_active else ("Free Step" if available else "Moved")
	_free_move_button.disabled = (not planning or not available or _card_targeting_active or _free_move_selection_active)


func _sync_visibility() -> void:
	card_hand_layer.visible = visible
	player_ui_layer.visible = visible
	end_turn_layer.visible = visible
	main_camera.enabled = visible
	main_camera.set_process(visible)
	if visible:
		main_camera.make_current()

func show_player_hand(player: PlayerCharacter) -> void:
	$CardHand/Hand.setup(player.hand, player)
	if _player != player:
		if is_instance_valid(_player):
			_player.health_changed.disconnect(_update_hp_bar)
		_player = player
		_player.health_changed.connect(_update_hp_bar)
		hp_bar.max_value = _player.max_hp
		_update_hp_bar(_player.hp)
	if _mana_pool != player.mana_pool:
		if _mana_pool != null:
			_mana_pool.update_mana_ui.disconnect(_update_mana_bar)
		_mana_pool = player.mana_pool
		_mana_pool.update_mana_ui.connect(_update_mana_bar)
		mana_bar.max_value = _mana_pool.get_max_mana()
		_update_mana_bar()

func _update_hp_bar(current_hp: int) -> void:
	hp_bar.value = current_hp

func _update_health_bar() -> void:
	if is_instance_valid(_player_character):
		player_stats_ui.set_health(_player_character.hp, _player_character.max_hp)

func _update_mana_bar() -> void:
	if _mana_pool != null:
		player_stats_ui.set_mana(_mana_pool.get_mana(), _mana_pool.get_max_mana())

## TODO Call after resolution phases
func play_effect(card_effect: CardEffect) -> void:
	# Play animation
	# Update ui for those effects
	card_effect_animation_ended.emit()

func _on_end_turn_button_pressed() -> void:
	if PlayerStateMachine.instance().get_player_can_place_cards():
		$CardHand/Hand.cancel_selection() # turn off card targeting at end turn
		cancel_targeting_requested.emit() # also cancel universal movement targeting
		print("Emit")
		player_ends_plan_phase.emit()

func _on_tutorial_button_start_tutorial() -> void:
	$Tutorial.start_tutorial()
