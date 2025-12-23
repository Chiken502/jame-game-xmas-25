extends Area2D

signal bell_rung

var clickable = false
var marker


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("click") or Input.is_action_just_pressed("right_click"):
		if clickable:
			$AnimationPlayer.play("ring")
			
			bell_rung.emit()


func _on_mouse_entered() -> void:
	clickable = true


func _on_mouse_exited() -> void:
	clickable = false
