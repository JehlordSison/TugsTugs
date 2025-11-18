extends States
class_name Player_Fall

@onready var animation = $"../../Animation"

var is_on_floor: bool

func EnterState():
	animation.play("fall")
	actor.character_physics.gravity_force = -800
	
func UpdatePhysicsState(_delta: float):
	if(actor.is_on_floor()):
		Set_State("Idle")
		
