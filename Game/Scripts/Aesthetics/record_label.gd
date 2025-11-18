extends AnimatedSprite2D

@onready var animation_player = $AnimationPlayer
@onready var song_title: Label = $SongTitle
@export var content: String

func _ready():
	song_title.text = content
	await get_tree().create_timer(3).timeout
	animation_player.play("hide")
	
