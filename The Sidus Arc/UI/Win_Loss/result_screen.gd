extends CanvasLayer

const WIN_ART := preload("res://UI/Win_Loss/win.png")
const LOSS_ART := preload("res://UI/Win_Loss/loss.png")
const WIN_MUSIC := preload("res://Audio/win_loss/win.mp3")
const LOSS_MUSIC := preload("res://Audio/win_loss/loss.mp3")
# The buttons are part of the source artwork, so place their hit areas in image coordinates.
const WIN_BUTTON := Rect2(742, 1069, 879, 262)
const LOSS_BUTTON := Rect2(743, 1113, 879, 262)

@onready var artwork: TextureRect = $Layout/Artwork
@onready var main_menu_button: Button = $Layout/Artwork/MainMenuButton
@onready var music: AudioStreamPlayer = $Music


func show_result(won: bool) -> void:
	artwork.texture = WIN_ART if won else LOSS_ART
	var button_rect := WIN_BUTTON if won else LOSS_BUTTON
	var image_size := artwork.texture.get_size()
	main_menu_button.anchor_left = button_rect.position.x / image_size.x
	main_menu_button.anchor_top = button_rect.position.y / image_size.y
	main_menu_button.anchor_right = button_rect.end.x / image_size.x
	main_menu_button.anchor_bottom = button_rect.end.y / image_size.y
	main_menu_button.accessibility_name = "Play Again" if won else "Restart"
	show()
	main_menu_button.grab_focus()
	var track: AudioStreamMP3 = WIN_MUSIC if won else LOSS_MUSIC
	track.loop = true
	music.stream = track
	music.play()


func _on_main_menu_button_pressed() -> void:
	music.stop()
	get_tree().reload_current_scene()
