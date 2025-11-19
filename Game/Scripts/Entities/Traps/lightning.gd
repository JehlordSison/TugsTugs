extends Node2D

@onready var lightning: AnimatedSprite2D = $AnimatedSprite2D
@onready var cloud: AnimatedSprite2D = $AnimatedSprite2D2
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var collision_shape_2d: CollisionShape2D = $Area2D/CollisionShape2D

@onready var lightning_sfx: AudioStreamPlayer = $Node/Lightning
@onready var cloud_sfx: AudioStreamPlayer = $Node/Cloud

func _ready() -> void:
	animation_player.play("Show")
	cloud_sfx.play()
	
func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	if(anim_name == "Show"):
		await get_tree().create_timer(0.4).timeout
		lightning.show()
		cloud.play()
		var num: int = randi_range(1,2)
		match num:
			1:
				lightning.play("Ligthning1")
			2:
				lightning.play("Ligthning2")
		if(!lightning_sfx.playing):
			lightning_sfx.play()
		collision_shape_2d.set_deferred("disabled", false)
		await get_tree().create_timer(.1).timeout
		collision_shape_2d.set_deferred("disabled", true)
		await cloud.animation_finished
		animation_player.play("Hide")
	elif(anim_name == "Hide"):
		queue_free()

func _exit_tree() -> void:
	queue_free()
	
func _on_area_2d_body_entered(body: Node2D) -> void:
	if (body is CharacterBody2D):
		if(body.is_in_group("player")):
			body.is_hurt.emit()
			body.velocity = Vector2.ZERO
			if(randf() < .5):
				body.velocity.x -= 200
			else:
				body.velocity.x += 200
				body.velocity.y -= 100
			
