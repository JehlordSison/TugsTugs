extends Node2D

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var collision_shape_2d: CollisionShape2D = $Area2D/CollisionShape2D

@onready var phase_1_timer: Timer = $Phase1Timer
@onready var phase_2_timer: Timer = $Phase2Timer
@onready var phase_3_timer: Timer = $Phase3Timer

@onready var bite: AudioStreamPlayer = $Node/Bite
@onready var set_up: AudioStreamPlayer = $Node/SetUp

var has_player: bool
var player: CharacterBody2D

func _ready() -> void:
	phase_1_timer.start()
	set_up.play()
	
func _on_area_2d_body_entered(body: Node2D) -> void:
	if (body is CharacterBody2D):
		if(body.is_in_group("player")):
			player = body
			has_player = true
			phase_3_timer.start()
			await phase_3_timer.timeout
			Phase2()
			if(has_player == true):
				player.velocity = Vector2.ZERO
				body.velocity.y -= 200
				body.is_hurt.emit()
				
func _on_area_2d_body_exited(body: Node2D) -> void:
	has_player = false

func _on_phase_1_timer_timeout() -> void:
	Phase1()
	
func _on_phase_2_timer_timeout() -> void:
	Phase2()
	
func Phase1() -> void:
	animated_sprite_2d.play("caution")
	phase_2_timer.start()
	
func Phase2() -> void:
	phase_1_timer.stop()
	phase_2_timer.stop()
	collision_shape_2d.set_deferred("disabled", true)
	animated_sprite_2d.play("bite")
	if!(bite.playing):
		bite.play()
	if(player != null and has_player == true):
		player.velocity = Vector2.ZERO
		player.velocity.y -= 200
		player.is_hurt.emit()
	await animated_sprite_2d.animation_finished
	queue_free()
