extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$CanvasLayer/calendar.visible=false
	$CanvasLayer/Button.visible=false
	$CanvasLayer/front/wrong.visible=false
	$CanvasLayer/home.visible=false
	$CanvasLayer/front.visible=false
	$drawernop.visible = false
	$drawerphone.visible = false
	$CanvasLayer/Panel/phone.visible=false
	$CanvasLayer/home/msg.visible=false
	$CanvasLayer/Panel/Label.visible=false
	$CanvasLayer/end.visible = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_calendar_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		$CanvasLayer/calendar.visible=true


func _on_x_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		$CanvasLayer/calendar.visible=false

func _on_y_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
			$CanvasLayer/Panel.visible=false
			$CanvasLayer/Y.visible= false
			$CanvasLayer/Button.visible=true
			




func _on_enter_pressed() -> void:
	if $CanvasLayer/front/passcode.text=="111115":
		$CanvasLayer/home.visible=true
		$CanvasLayer/front.visible=false
	else:
		$CanvasLayer/front/wrong.visible=true


func _on_rightdrawer_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		$drawerphone.visible = true
			


func _on_drawerphone_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			$drawernop.visible = true
			$CanvasLayer/front.visible=true
			$CanvasLayer/Panel/phone.visible=true
			$drawerphone.visible=false

func _on_p_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			$CanvasLayer/front.visible = false
			
func _on_button_2_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main.tscn")

			


func _on_button_pressed() -> void:
	$CanvasLayer/Panel.visible=true
	$CanvasLayer/Y.visible=true


func _on_h_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		$CanvasLayer/home.visible=false


func _on_area_2d_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			pass


func _on_wa_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			$CanvasLayer/home/msg.visible=true
			$CanvasLayer/Panel/Label.visible=true


func _on_win_body_entered(body: Node2D) -> void:
	if body.name== "mc":
		if $CanvasLayer/Panel/Label.visible:
			$CanvasLayer/end.visible = true
		else:
			$CanvasLayer/fail.visible = true
