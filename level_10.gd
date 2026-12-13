extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass



func _on_y_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		$CanvasLayer/Panel.visible=false
		$CanvasLayer/Y.visible= false
		$CanvasLayer/Button.visible=true





func _on_cx_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			$CanvasLayer/home/pic.visible=false
			$CanvasLayer/home/cx.visible=false


func _on_h_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			$CanvasLayer/home.visible=false


func _on_xx_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			$CanvasLayer/home/xx.visible=false
			$CanvasLayer/home/photos.visible=false
			$CanvasLayer/home/pic.visible=false


func _on_phone_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		$phone.visible=false
		$CanvasLayer/Panel/phone.visible=true
		$CanvasLayer/front.visible=true


func _on_enter_pressed() -> void:
	if $CanvasLayer/front/passcode.text=="111115":
		$CanvasLayer/home.visible=true
		$CanvasLayer/front.visible=false
	else:
		$CanvasLayer/front/wrong.visible=true


func _on_button_pressed() -> void:
	$CanvasLayer/Panel.visible= true
	$CanvasLayer/Y.visible= true
	$CanvasLayer/Button.visible=false



func _on_albumshelf_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			$noalbum.visible=true
			$albumshelf.visible=false
			$CanvasLayer/Panel/album.visible=true
			$CanvasLayer/green.visible=true
			$CanvasLayer/green/x.visible=true


func _on_green2_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			$CanvasLayer/Panel/Label.visible=true


func _on_x_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			$CanvasLayer/end.visible = true
			$CanvasLayer/green.visible=false
			


func _on_ended_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			$CanvasLayer/Panel/Label.visible=true
			
func _on_button_2_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main.tscn")
