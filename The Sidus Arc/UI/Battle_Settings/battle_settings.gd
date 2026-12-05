extends CanvasLayer

const MasterVolume = preload("res://Audio/master_volume.gd")

@onready var gear: TextureButton = $Gear
@onready var click_away: Control = $ClickAway
@onready var panel: PanelContainer = $Panel
@onready var volume_slider: HSlider = %VolumeSlider
@onready var audio_progress: TextureProgressBar = %AudioProgress


func _ready() -> void:
	visibility_changed.connect(_on_visibility_changed)


func _input(event: InputEvent) -> void:
	if visible and panel.visible and event.is_action_pressed("ui_cancel"):
		_set_open(false)
		get_viewport().set_input_as_handled()


func _on_gear_pressed() -> void:
	_set_open(not panel.visible)


func _on_click_away_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		_set_open(false)


func _on_visibility_changed() -> void:
	if not visible:
		_set_open(false)


func _set_open(open: bool) -> void:
	panel.visible = open
	click_away.visible = open
	if open:
		var volume := MasterVolume.get_percent()
		volume_slider.set_value_no_signal(volume)
		audio_progress.value = volume
		volume_slider.grab_focus()
	elif visible:
		gear.grab_focus()


func _on_volume_changed(value: float) -> void:
	audio_progress.value = value
	MasterVolume.set_percent(value)


func _on_main_menu_pressed() -> void:
	get_tree().reload_current_scene()
