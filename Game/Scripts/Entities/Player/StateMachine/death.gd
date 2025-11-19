extends States
class_name Player_Death

@onready var animation = $"../../Animation"
@onready var death: AudioStreamPlayer = $"../../SFX/Death"

func EnterState():
	get_camera_shake()
	actor.set_collision_layer_value(2, false)
	actor.character_physics.can_move = false
	actor.character_physics.can_jump = false
	actor.controls.can_input = false
	actor.get_game_speed().pause_music()
	animation.play("death")
	if(!death.playing):
		death.play()
	await get_tree().create_timer(.2).timeout
	actor.character_physics.enable_gravity = false
	actor.velocity = Vector2.ZERO
	await get_tree().create_timer(2).timeout
	GameHandler.GameRestart()

func get_camera_shake() -> void:
	var camera: Camera2D = get_tree().get_first_node_in_group("camera_shake")
	camera.shake_light()
