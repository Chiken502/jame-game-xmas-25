extends Area2D

var value = "0"
var clickable = false
var tween : Tween

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("click") or Input.is_action_just_pressed("right_click"):
		if clickable:
			$AnimationPlayer.play("clikced")
			$tinkle.play()

func update(new_value):
	if tween:
		tween.stop()
		tween = null
	value = new_value
	$Node2D/Label.text = value
	$Node2D.scale = Vector2(1.2, 1.2)
	tween = get_tree().create_tween()
	tween.tween_property($Node2D, "scale", Vector2(1, 1), 0.25).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_ELASTIC)


func _on_mouse_entered() -> void:
	clickable = true


func _on_mouse_exited() -> void:
	clickable = true
