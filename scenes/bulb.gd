extends Node2D

var colors = [
	Color("fff1e8"),
	Color.from_rgba8(255, 0, 77),
	Color.from_rgba8(255, 163, 0),
	Color.from_rgba8(255, 236, 39),
	Color.from_rgba8(0, 228, 54),
	Color.from_rgba8(41, 73, 255),
	Color.from_rgba8(255, 119, 168),
	#Color.from_rgba8(0, 135, 81)
]
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Sprite2D.material = ShaderMaterial.new()
	$Sprite2D.material.shader = preload("res://scenes/bulb.gdshader")
	var new_color = colors[randi_range(0, len(colors) - 1)]
	print(new_color)
	$Sprite2D.material.set_shader_parameter("new_color", new_color)
	$Sprite2D.material.set_shader_parameter("prev_color", Color("fff1e8"))
	
	$CPUParticles2D.modulate = new_color
	
	$CPUParticles2D.emitting = true
	
	$tinkle.play()
	
	var tween = get_tree().create_tween()
	tween.tween_property($Sprite2D, "scale", Vector2(1, 1), 0.4).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_ELASTIC)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
