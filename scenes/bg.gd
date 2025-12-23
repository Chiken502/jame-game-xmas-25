extends Node2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func playing_game():
	$CPUParticles2D.amount = 200
	$CPUParticles2D.orbit_velocity_min = -0.3
	$CPUParticles2D.orbit_velocity_max = 0.3
