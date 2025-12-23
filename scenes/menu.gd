extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_button_pressed() -> void: # play
	Manger.mode = Manger.NORMAL
	get_tree().change_scene_to_file("res://scenes/main.tscn")


func _on_button_2_pressed() -> void: # play hard
	get_tree().change_scene_to_file("res://scenes/tutorial.tscn")

func _on_button_3_pressed() -> void: # Credits
	get_tree().change_scene_to_file("res://scenes/credits.tscn")


func _on_button_4_pressed() -> void: # hard mode
	Manger.mode = Manger.HARD
	get_tree().change_scene_to_file("res://scenes/main.tscn")
