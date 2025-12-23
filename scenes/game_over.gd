extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$ColorRect.modulate = Color.TRANSPARENT
	$Title.modulate = Color.TRANSPARENT
	$div.modulate = Color.TRANSPARENT
	$div2.modulate = Color.TRANSPARENT
	
	$VBoxContainer/Lights.hide()
	$VBoxContainer/Mice.hide()
	$VBoxContainer/Time.hide()
	$VBoxContainer/div.hide()
	$VBoxContainer/Total.hide()
	$Buttons.modulate = Color.TRANSPARENT


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func reveal(slow: bool, amount_bulbs, amount_mice):
	
	var tween = get_tree().create_tween()
	if slow:
		tween.tween_property($ColorRect, "modulate", Color.WHITE, 3)
	else:
		tween.tween_property($ColorRect, "modulate", Color.WHITE, 1)
		
	await get_tree().create_timer(1)
	
	$Buttons/Play.disabled = false
	$Buttons/Credits.disabled = false
	$Buttons/Menu.disabled = false
	
	$Buttons/Play.mouse_filter = MouseFilter.MOUSE_FILTER_STOP
	$Buttons/Credits.mouse_filter = MouseFilter.MOUSE_FILTER_STOP
	$Buttons/Menu.mouse_filter = MouseFilter.MOUSE_FILTER_STOP
	
	var time_mult = 1
	if slow: # Time Out
		time_mult += 0.5
		$Title/Reason.text = "Out Of Time"
	else:
		time_mult -= 0.5
		$Title/Reason.text = "Guessed Wrong"
	
	if Manger.mode == Manger.HARD:
		$Title/Reason.text = "HARD MODE: " + $Title/Reason.text
	
	tween.parallel().tween_property($Title, "modulate", Color.WHITE, 1)
	tween.parallel().tween_property($div, "modulate", Color.WHITE, 1)
	
	tween.tween_callback(score)
	
	# All Values
	$VBoxContainer/Lights.text = "Light Bulbs" + (" ".repeat(21 - len(str(amount_bulbs)))) + str(amount_bulbs)
	$VBoxContainer/Mice.text = "Num of Mice" + (" ".repeat(19 - len(str(amount_mice)))) + str(amount_mice)
	
	$VBoxContainer/Time.text = "Time Mult" + "                  " + "x" + str(time_mult)
	
	var total_score = (maxi(0, int(((amount_mice * 20) - (amount_bulbs * 2)) * time_mult))) * 10 #no negetive values
	$VBoxContainer/Total.text = "Total" + " ".repeat(30 - len(str(total_score))) + str(total_score)
	
	var button_tween = get_tree().create_tween()
	button_tween.tween_property($Buttons, "modulate", Color.WHITE, 3.0)


func score():
	await get_tree().create_timer(1).timeout
	$VBoxContainer/Lights.show()
	$"audio/little score".play()
	
	await get_tree().create_timer(1).timeout
	$VBoxContainer/Mice.show()
	$"audio/little score".play()
	
	await get_tree().create_timer(1).timeout
	$VBoxContainer/Time.show()
	$"audio/little score".play()
	
	await get_tree().create_timer(1).timeout
	$VBoxContainer/div.show()
	$VBoxContainer/Total.show()
	$"audio/big score".play()
	return


func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main.tscn")


func _on_credits_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/credits.tscn")


func _on_menu_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/menu.tscn")
