class_name SettingsMenu extends Node2D


signal back_pressed


const MAIN_MENU_SCENE := "res://Game/root.tscn"
const MasterVolume = preload("res://Audio/master_volume.gd")


@onready var back_button: TextureButton = %Back
@onready var fullscreen_button: CheckBox = %FullsreenCheck
@onready var volume_slider: HSlider = %AudioSlider
@onready var volume_progress: TextureProgressBar = %AudioProgress


func _ready() -> void:
	back_button.pressed.connect(_on_back_pressed)

	var window_mode := DisplayServer.window_get_mode()
	fullscreen_button.button_pressed = (
		window_mode == DisplayServer.WINDOW_MODE_FULLSCREEN
		or window_mode == DisplayServer.WINDOW_MODE_EXCLUSIVE_FULLSCREEN
	)
	fullscreen_button.toggled.connect(_on_fullscreen_toggled)

	var current_volume := MasterVolume.get_percent()

	volume_slider.min_value = 0
	volume_slider.max_value = 100
	volume_slider.value = current_volume
	volume_progress.value = current_volume

	volume_slider.value_changed.connect(_on_volume_changed)
	
	
func _on_back_pressed() -> void:
	if back_pressed.get_connections().size() > 0:
		back_pressed.emit()
	else:
		get_tree().change_scene_to_file(MAIN_MENU_SCENE)


func _on_fullscreen_toggled(enabled: bool) -> void:
	if enabled:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
	else:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)


func _on_volume_changed(value: float) -> void:
	volume_progress.value = value
	MasterVolume.set_percent(value)
