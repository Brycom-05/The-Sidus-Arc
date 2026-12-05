class_name MainMenu extends Node2D


signal start_game(stage_index: int)


@onready var start_button: TextureButton = %Start
@onready var stage_buttons: HBoxContainer = %StageButtons
@onready var settings_button: TextureButton = %Settings
@onready var quit_button: TextureButton = %Quit
@onready var background_music: AudioStreamPlayer = $BackgroundMusic
@onready var menu_layer: CanvasLayer = $Menu


const GAME_SCENE := preload("res://Map/level_manager.tscn")
const SETTINGS_SCENE := preload("res://Main_Menu/settings_menu.tscn")

var _settings_menu: SettingsMenu = null


func _ready() -> void:
	start_button.pressed.connect(_on_start_pressed.bind(0))
	%Stage2.pressed.connect(_on_start_pressed.bind(1))
	%Stage3.pressed.connect(_on_start_pressed.bind(2))
	settings_button.pressed.connect(_on_settings_pressed)
	quit_button.pressed.connect(_on_quit_pressed)

	if background_music.stream is AudioStreamMP3:
		(background_music.stream as AudioStreamMP3).loop = true
	background_music.play()

	start_button.grab_focus()


func _input(event: InputEvent) -> void:
	if not menu_layer.visible or not (event is InputEventKey):
		return

	if not event.pressed or event.is_echo():
		return
	var key: Key = event.keycode if event.keycode != KEY_NONE else event.physical_keycode
	if key == KEY_A:
		stage_buttons.visible = not stage_buttons.visible
		if not stage_buttons.visible and get_viewport().gui_get_focus_owner() == null:
			start_button.grab_focus()
		get_viewport().set_input_as_handled()


func _on_start_pressed(stage_index: int) -> void:
	background_music.stop()
	start_game.emit(stage_index)


func _on_settings_pressed() -> void:
	if _settings_menu != null:
		return
	menu_layer.visible = false
	_settings_menu = SETTINGS_SCENE.instantiate()
	_settings_menu.back_pressed.connect(_on_settings_back)
	add_child(_settings_menu)


func _on_settings_back() -> void:
	if _settings_menu != null:
		_settings_menu.queue_free()
		_settings_menu = null
	menu_layer.visible = true
	start_button.grab_focus()


func _on_quit_pressed() -> void:
	get_tree().quit()
