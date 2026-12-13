extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$CanvasLayer/email.visible=false
	$CanvasLayer/Button.visible=false
	$CanvasLayer/end.visible=false
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_computer_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		$CanvasLayer/computer.visible = true


func _on_gmail_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			$CanvasLayer/email.visible = true
			$CanvasLayer/computer/X.visible = true
			$CanvasLayer/Panel/evidence.visible = true
		


func _on_x_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
		if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
			$CanvasLayer/computer.visible=false
			$CanvasLayer/email.visible=false


func _on_y_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
			$CanvasLayer/Panel.visible=false
			$CanvasLayer/Y.visible= false
			$CanvasLayer/Panel/evidence.visible=false
			$CanvasLayer/Button.visible=true


func _on_button_pressed() -> void:
	$CanvasLayer/Panel.visible= true
	$CanvasLayer/Y.visible= true

func _on_button_2_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main.tscn")
	
func _on_win_body_entered(body: Node2D) -> void:
	if body.name== "mc":
		if $CanvasLayer/Panel/evidence.visible:
			$CanvasLayer/end.visible = true
		else:
			$CanvasLayer/fail.visible = true
