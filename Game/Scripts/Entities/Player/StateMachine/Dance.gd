extends States
class_name Player_Dance

@onready var animation = $"../../Animation"

func EnterState():
	Set_State("Dance")
	animation.play("dance")
	await get_tree().create_timer(3).timeout
	get_game_iover()
	
func get_game_iover() -> void:
	var interface: Node = get_tree().get_first_node_in_group("game_over")
	interface._on_game_speed_finished()

#func InputState(_input: InputEvent):
		
#func _on_controls_has_input(dir):
	#match dir:
		#"Right":
			#Set_State("Hop")
		#"Left":
			#Set_State("Hop")
		#"Up":
			#Set_State("Jump")
		
