extends Control

@export var next_scene : PackedScene

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$fade.modulate = Color.WHITE
	var tween = get_tree().create_tween()
	tween.tween_property($fade, "modulate", Color.TRANSPARENT, 1)
	await tween.finished
	$Timer.start()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_timer_timeout() -> void:
	var tween = get_tree().create_tween()
	tween.tween_property($fade, "modulate", Color.WHITE, 1)
	await tween.finished
	get_tree().change_scene_to_packed(next_scene)
