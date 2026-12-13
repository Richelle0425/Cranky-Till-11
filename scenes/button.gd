extends Button


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/level_1.tscn") # Replace with function body.


func _on_button_2_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/level_2.tscn")


func _on_button_3_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/level_3.tscn")


func _on_button_4_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/level_4.tscn")


func _on_button_5_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/level_5.tscn")


func _on_button_6_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/level_6.tscn")


func _on_button_7_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/level_7.tscn")


func _on_button_8_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/level_8.tscn")


func _on_button_9_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/level_9.tscn")


func _on_button_10_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/level_10.tscn")
