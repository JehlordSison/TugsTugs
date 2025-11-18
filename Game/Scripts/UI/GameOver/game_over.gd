extends CanvasLayer

var score: int 
var tiles_hit: int
var combo: int

@export var next_scene: String

func _on_game_speed_finished() -> void:
	show()

func _on_retry_button_pressed():
	GameHandler.GameRestart()

func _on_menu_button_pressed():
	GameHandler.GameMenu
	get_tree().change_scene_to_file("res://Game/UI/Menu/menu.tscn")

func _on_next_button_pressed():
	get_tree().change_scene_to_file(next_scene)
