extends Area2D

signal clicked(mouse_pos : Vector2)

var mouse_in = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("click"):
		handle_click()

func handle_click():
	var mouse_pos = get_global_mouse_position()
	
	if Geometry2D.is_point_in_polygon(mouse_pos, $CollisionPolygon2D.polygon):
		clicked.emit(mouse_pos)

func _on_mouse_entered() -> void:
	mouse_in = true


func _on_mouse_exited() -> void:
	mouse_in = false
