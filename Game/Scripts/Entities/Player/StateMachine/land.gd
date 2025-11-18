extends States
class_name Player_Landed

@onready var animation: AnimatedSprite2D = $"../../Animation"

func EnterState():
	animation.play("landed")
	await animation.animation_finished
	if(actor.state_machine.current_state.name == "Landed"):
		Set_State("Idle")
	
func UpdatePhysicsState(_delta: float):
	if!(actor.is_on_floor()):
		Set_State("Fall")
