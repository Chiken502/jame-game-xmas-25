extends Node2D

var santa_mouse_pos : Vector2

var santa_mouse : Node2D
var previous_mice = []

var marker : Area2D = null

var time = 60

var bulbs_amount = 0
var game_running = true

func _ready() -> void:
	AudioManager.speed_up()
	$Bg.playing_game()
	$"Game Over".show()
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
	var mouse_pos = get_global_mouse_position()
	
	if not marker:
		marker = preload("res://scenes/marker.tscn").instantiate()
		add_child(marker)
	
	if Manger.mode == Manger.HARD:
		marker.scale = Vector2(0.7, 0.7)
	else:
		marker.scale = Vector2(1.2, 1.2)
	
	var tween = get_tree().create_tween()
	tween.tween_property(marker, "scale", marker.scale - Vector2(0.2, 0.2), 0.4).set_trans(Tween.TRANS_ELASTIC).set_ease(Tween.EASE_OUT)
	marker.emit()
	marker.global_position = mouse_pos

func mouse_found():
	position_santa_mouse()
	
	var tween = get_tree().create_tween()
	tween.tween_property(marker, "modulate", Color.TRANSPARENT, 2)
	tween.tween_callback(marker.queue_free)
	marker = null

func _on_tree_clicked(mouse_pos: Vector2) -> void:
	if not game_running:
		return
	
	var bulb = preload("res://scenes/bulb.tscn").instantiate()
	
	bulb.position = mouse_pos
	
	$Bulbs.add_child(bulb)
	
	var dir = (santa_mouse_pos - mouse_pos)
	
	print(dir)
	
	var rot = dir.angle() + PI / 2
	
	if Manger.mode == Manger.HARD:
		rot += randf_range(-0.4, 0.4)
	
	bulb.rotation = rot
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
				$"Game Over".reveal(false, bulbs_amount, len(previous_mice))
				$failure.play()
				AudioManager.slow_down()
				
				var tween = get_tree().create_tween().parallel()
				$Time.hide()
				tween.tween_property(marker, "modulate", Color(1, 1, 1, 0.25), 1.5)
				for mice in previous_mice:
					mice.hide()
				
				tween.tween_property(santa_mouse, "modulate", Color(1, 1, 1, 0.25), 5)
				
				
				print("lost")
				game_running = false


func _on_timer_timeout() -> void:
	if not game_running:
		$Time/Timer.stop()
	
	if time > 0:
		time -= 1
		$Time.text = str(time)
		if time == 3:
			$"Time/time passing".play()
	else:
		game_running = false
		AudioManager.slow_down()
		$Time/Timer.stop()
		$"Game Over".reveal(true, bulbs_amount, len(previous_mice))
		for mice in previous_mice:
					mice.hide()
		if santa_mouse:
			santa_mouse.hide()
		var tween = get_tree().create_tween()
		tween.tween_property($Time, "modulate", Color.TRANSPARENT, 1.5)
		if marker:
			marker.queue_free()
		game_running = false
