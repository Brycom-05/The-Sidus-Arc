extends Node2D

@onready var level_manager := $LevelManager
@onready var ui_controller := $UIController
@onready var main_menu := $MainMenu
@onready var result_screen := $ResultScreen

func _ready() -> void:
	level_manager.hide()
	ui_controller.hide()
	
	BattleController.instantiate($SpellAudio)
	
	main_menu.start_game.connect(_on_start_game)
	level_manager.game_finished.connect(_on_game_finished)
	
	
func _on_start_game(stage_index: int) -> void:
	main_menu.queue_free()
	level_manager.start_level(stage_index)
	ui_controller.show()
	$UIController/MainCamera.center_on_map()
	level_manager.show()


func _on_game_finished(won: bool) -> void:
	ui_controller.hide()
	level_manager.hide()
	result_screen.show_result(won)
