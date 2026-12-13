extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass
 


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_drawerclosed_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			$drawerdiary.visible=true
			$drawerclosed.visible=false


func _on_drawerdiary_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			$drawerempty.visible=true
			$drawerdiary.visible=false
			$CanvasLayer/Panel/diary.visible=true
			$CanvasLayer/diary.visible=true
			$CanvasLayer/X.visible=true



func _on_win_body_entered(body: Node2D) -> void:
	if body.name== "mc":
		if $CanvasLayer/diary.visible:
			$CanvasLayer/end.visible = true
		else:
			$CanvasLayer/fail.visible = true


func _on_x_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			$CanvasLayer/X.visible=false
			$CanvasLayer/diary.visible=false


func _on_button_pressed() -> void:
	$CanvasLayer/Panel.visible= true
	$CanvasLayer/Y.visible= true
	$CanvasLayer/Button.visible=false


func _on_y_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		$CanvasLayer/Panel.visible=false
		$CanvasLayer/Y.visible= false
		$CanvasLayer/Button.visible=true
		
func _on_button_2_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main.tscn")
