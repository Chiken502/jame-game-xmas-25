extends Node

var tween : Tween

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("click") or Input.is_action_just_pressed("right_click"):
		$clicks.play()

func speed_up():
	if tween:
		tween.stop()
	$AudioStreamPlayer.pitch_scale = 1.5

func slow_down():
	tween = null
	tween = get_tree().create_tween()
	tween.tween_property($AudioStreamPlayer, "pitch_scale", 1.0, 3)
