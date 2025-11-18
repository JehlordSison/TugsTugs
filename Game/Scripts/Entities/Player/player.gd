extends CharacterBody2D

@onready var character_physics: Node = $CharacterPhysics
@onready var controls: Node = $Controls

@onready var state_machine = $StateMachine
@onready var label = $Label
signal is_hurt

func _physics_process (delta):
	character_physics.Gravity(delta)
	move_and_slide()
	label.text = str(state_machine.current_state.name)

func _on_is_hurt() -> void:
	state_machine.current_state.Set_State("Death")
	print("true")

func get_game_speed() -> Node:
	var game_speed = get_tree().get_first_node_in_group("game_speed")
	return game_speed 

func _on_game_speed_finished() -> void:
	state_machine.current_state.Set_State("Dance")
