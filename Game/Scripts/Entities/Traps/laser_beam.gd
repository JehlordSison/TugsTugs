extends Node2D

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var collision_shape_2d: CollisionShape2D = $Area2D/CollisionShape2D

func _on_animated_sprite_2d_frame_changed() -> void:
	# Safety check
	if not animated_sprite_2d or not animated_sprite_2d.sprite_frames:
		return
	
	# Get total frames in current animation
	var current_animation = animated_sprite_2d.animation
	var total_frames = animated_sprite_2d.sprite_frames.get_frame_count(current_animation)
	
	# Enable collision only on frames 3-4 (out of total frames)
	if animated_sprite_2d.frame > 6 and animated_sprite_2d.frame < 9:
		collision_shape_2d.set_deferred("disabled", false)
	else:
		collision_shape_2d.set_deferred("disabled", true)

func _on_area_2d_body_entered(body: Node2D) -> void:
	if (body is CharacterBody2D):
		if(body.is_in_group("player")):
			body.is_hurt.emit()		

func _on_animated_sprite_2d_animation_finished() -> void:
	queue_free()
