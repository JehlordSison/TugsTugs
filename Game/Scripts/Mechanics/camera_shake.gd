extends Camera2D

# Shake parameters
var shake_intensity: float = 0.0
var shake_magnitude: float = 0.0
var shake_duration: float = 0.0
var shake_timer: float = 0.0

# Original position to return to
var original_offset: Vector2 = Vector2.ZERO

func _ready():
	original_offset = offset

func _process(delta: float) -> void:
	if shake_timer > 0:
		shake_timer -= delta
		
		# Reduce intensity over time for smooth decay
		shake_intensity = lerp(shake_intensity, 0.0, delta * 5.0)
		
		# Apply random shake offset
		offset = original_offset + Vector2(
			randf_range(-shake_magnitude, shake_magnitude) * shake_intensity,
			randf_range(-shake_magnitude, shake_magnitude) * shake_intensity
		)
		
		# Stop shaking when time runs out
		if shake_timer <= 0:
			shake_intensity = 0.0
			offset = original_offset
	else:
		# Smoothly return to original position
		offset = lerp(offset, original_offset, delta * 10.0)

# Main function to trigger shake
func shake(duration: float = 0.3, magnitude: float = 10.0, intensity: float = 1.0) -> void:
	shake_duration = duration
	shake_magnitude = magnitude
	shake_intensity = intensity
	shake_timer = duration
	
# Preset shake functions for convenience
func shake_light() -> void:
	shake(0.2, 5.0, 0.5)

func shake_medium() -> void:
	shake(0.3, 10.0, 1.0)

func shake_heavy() -> void:
	shake(0.5, 20.0, 1.5)

func shake_explosion() -> void:
	shake(0.8, 30.0, 2.0)

# Stop shake immediately
func stop_shake() -> void:
	shake_timer = 0.0
	shake_intensity = 0.0
	offset = original_offset
