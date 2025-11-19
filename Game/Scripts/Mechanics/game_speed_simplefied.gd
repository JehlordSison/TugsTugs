extends AudioStreamPlayer

@onready var music = $"."
@export var song_bpm: float = 140
var beat_per_seconds: float = 60.0 / song_bpm
var beat_number: int = 0
var song_progress: float = 0
var previous_song_progress: float = 0.0

@export var song_is_looped: bool = false

signal tick
signal unhandled_tick
signal count_before_emit_changed(new_value: int)
signal song_looped  # New signal for when song loops

# Fixed: Initialize update_count independently
@export var update_count: int = 2: 
	set(val):
		update_count = val
		count_before_emit = val
		reset_count_before_emit = val
		count_before_emit_changed.emit(val)

var count_before_emit: int = 2
var reset_count_before_emit: int = 2

var track_started: bool = false 
var track_playing: bool = false
var track_finished: bool = false
var track_paused: bool = false

func _ready():
	# Initialize
	count_before_emit = update_count
	reset_count_before_emit = update_count
	beat_per_seconds = 60.0 / song_bpm
	
	# Set loop mode on the AudioStreamPlayer
	if song_is_looped and stream:
		if stream is AudioStreamMP3:
			stream.loop = true
		elif stream is AudioStreamOggVorbis:
			stream.loop = true
		elif stream is AudioStreamWAV:
			stream.loop_mode = AudioStreamWAV.LOOP_FORWARD

func _process(delta: float) -> void:
	play_track()
	
func play_track() -> void:
	if check_track() == true:
		song_progress = music.get_playback_position() + AudioServer.get_time_since_last_mix()
		
		# Detect loop: when song_progress goes backward
		if song_progress < previous_song_progress:
			# Song looped! Reset beat tracking
			beat_number = 0
			count_before_emit = reset_count_before_emit
			song_looped.emit()
			print("Song looped - beat tracking reset")
		
		previous_song_progress = song_progress
		
		var new_beat = int(floor(song_progress / beat_per_seconds))
		
		if new_beat > beat_number:
			var beats_passed = new_beat - beat_number
			unhandled_tick.emit()
			
			# Process each beat that passed
			for i in range(beats_passed):
				do_something()
				count_before_emit -= 1
				
				if count_before_emit <= 0:
					tick.emit()
					count_before_emit = reset_count_before_emit
			
			beat_number = new_beat

func check_track() -> bool:
	if track_started == true and track_finished == false:
		if track_paused == false:
			track_playing = true
	else:
		track_playing = false
	return track_playing

func _on_finished() -> void:
	if song_is_looped == false:
		track_finished = true
	else:
		# For looped songs, reset tracking
		beat_number = 0
		song_progress = 0.0
		previous_song_progress = 0.0
		count_before_emit = reset_count_before_emit
		song_looped.emit()
	
func do_something() -> void:
	pass
	
# ===== Manual Controls =====
func start_music():
	"""Manually start the music"""
	music.play()
	if music.playing:
		track_started = true
		track_playing = true
		track_finished = false  # Reset finished state

func restart_music():
	"""Restart the music from the beginning"""
	music.stop()
	beat_number = 0
	song_progress = 0
	previous_song_progress = 0.0
	count_before_emit = reset_count_before_emit
	track_finished = false
	music.play()
	if music.playing:
		track_started = true
		track_playing = true

func pause_music():
	if track_started == true:
		music.stream_paused = true
		track_paused = true
		track_playing = false

func resume_music():
	if track_started == true:
		track_paused = false
		music.stream_paused = false
		track_playing = true
	
func stop_music() -> void:
	music.stop()
	track_started = false
	track_playing = false
	track_finished = true
	beat_number = 0
	song_progress = 0.0
	previous_song_progress = 0.0
	count_before_emit = reset_count_before_emit

# ===== Utilities =====
func get_game_interface() -> CanvasLayer:
	var game_interface: CanvasLayer = get_tree().get_first_node_in_group("game_interface")
	return game_interface

func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("Start"):
		start_music()
	if Input.is_action_just_pressed("Pause"):
		if track_playing == true:
			pause_music()
		else:
			resume_music()
	if Input.is_action_just_pressed("Restart"):
		restart_music()
