extends Node2D

var santa_mouse_pos : Vector2

var santa_mouse : Node2D
var previous_mice = []

var marker : Area2D = null

var time = 60

var bulbs_amount = 0
var game_running = true


var tutorial_step = 1
var steps = ["Click To Place A Light Bulb", 
"They Will Point You In The Direction Of Santa Mouse", 
"Once You Think You Know Where He Is, \nRight Click To Place a marker", 
"Then Ring The Dinner Bell To Call Santa \nMouse Out And See If Your Right"]

func _ready() -> void:
	$ColorRect.show()
	$ColorRect.modulate = Color.TRANSPARENT
	position_santa_mouse()

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("right_click"):
		place_marker()

func position_santa_mouse():
	var poly = $tree/CollisionPolygon2D.polygon
	
	var in_poly = false
	var temp_santa_mouse_pos
	
	while not in_poly:
		temp_santa_mouse_pos = Vector2(randi_range(50, 550), randi_range(50, 550))
		
		in_poly = Geometry2D.is_point_in_polygon(temp_santa_mouse_pos, poly)
	
	santa_mouse_pos = temp_santa_mouse_pos
	print(santa_mouse_pos)

func reveal_santa_mouse():
	if santa_mouse:
		#santa_mouse.clear()
		previous_mice.append(santa_mouse)
		santa_mouse = null
	
	var mouse = preload("res://scenes/mouse.tscn").instantiate()
	
	$Mice.add_child(mouse)
	
	santa_mouse = mouse
	santa_mouse.position = santa_mouse_pos

func place_marker():
	if not game_running:
		return
	
	if tutorial_step == 3:
		$tutorial.text = steps[3]
		tutorial_step += 1
		$AudioStreamPlayer2D.play()
		tween_tutorial_text()
	
	var mouse_pos = get_global_mouse_position()
	
	if not marker:
		marker = preload("res://scenes/marker.tscn").instantiate()
		
		add_child(marker)
	
	marker.global_position = mouse_pos

func mouse_found():
	
	
	var tween = get_tree().create_tween()
	tween.tween_property(marker, "modulate", Color.TRANSPARENT, 2)
	tween.tween_callback(marker.queue_free)
	marker = null
	
	await get_tree().create_timer(1).timeout
	var new_tween = get_tree().create_tween()
	new_tween.tween_property($ColorRect, "modulate", Color.WHITE, 1)
	await new_tween.finished
	Manger.mode = Manger.NORMAL
	get_tree().change_scene_to_file("res://scenes/main.tscn")

func _on_tree_clicked(mouse_pos: Vector2) -> void:
	if not game_running:
		return
	
	if tutorial_step == 1:
		$tutorial.text = steps[1]
		tutorial_step += 1
		$AudioStreamPlayer2D.play()
		tween_tutorial_text()
	elif tutorial_step == 2:
		$tutorial.text = steps[2]
		tutorial_step += 1
		$AudioStreamPlayer2D.play()
		tween_tutorial_text()
	
	var bulb = preload("res://scenes/bulb.tscn").instantiate()
	
	bulb.position = mouse_pos
	
	$Bulbs.add_child(bulb)
	
	var dir = (santa_mouse_pos - mouse_pos)
	
	print(dir)
	
	bulb.rotation = dir.angle() + PI / 2
	print("bulb, :", bulb.rotation_degrees)
	
	bulbs_amount += 1
	$"Bulb Indicator".update(str(bulbs_amount))


func _on_dinnr_bell_bell_rung() -> void:
	if marker and game_running:
		reveal_santa_mouse()
		
		
		if Geometry2D.is_point_in_circle(santa_mouse_pos, marker.position, 45):
			print("won")
			
			mouse_found()
		else:
			if game_running:
				position_santa_mouse()
				
				$tutorial.text = "Try Again. Santa Mouse Has Moved Now"
				$AudioStreamPlayer2D.play()
				tween_tutorial_text()
				
				print("lost")

func tween_tutorial_text():
	var tween = get_tree().create_tween()
	$tutorial.scale = Vector2(1.2, 1.2)
	tween.tween_property($tutorial, "scale", Vector2(1, 1), 0.5).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_ELASTIC)
