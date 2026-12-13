extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$CanvasLayer/home/xx.visible=false
	$CanvasLayer/home/nancypage.visible=false
	$CanvasLayer/home/pic.visible=false
	$CanvasLayer/home/cx.visible=false
	$CanvasLayer/end.visible=false
	$CanvasLayer/Panel/Label.visible=false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_nancypage_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			$CanvasLayer/home/pic.visible=true
			$CanvasLayer/home/cx.visible=true


func _on_win_body_entered(body: Node2D) -> void:
	if body.name== "mc":
		if $CanvasLayer/Panel/Label.visible:
			$CanvasLayer/end.visible = true
		else:
			$CanvasLayer/fail.visible = true


func _on_phone_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			$phone.visible=false
			$CanvasLayer/Panel/phone.visible=true
			$CanvasLayer/front.visible=true


func _on_sm_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			$CanvasLayer/home/nancypage.visible=true
			$CanvasLayer/home/xx.visible=true


func _on_xx_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			$CanvasLayer/home/xx.visible=false
			$CanvasLayer/home/nancypage.visible=false
			$CanvasLayer/home/pic.visible=false
			$CanvasLayer/home/sarahpage.visible=false

func _on_cx_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			$CanvasLayer/home/pic.visible=false
			$CanvasLayer/home/cx.visible=false
			$CanvasLayer/home/pic2.visible=false


func _on_h_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			$CanvasLayer/home.visible=false


func _on_p_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			$CanvasLayer/front.visible = false


func _on_enter_pressed() -> void:
	if $CanvasLayer/front/passcode.text=="111115":
		$CanvasLayer/home.visible=true
		$CanvasLayer/front.visible=false
	else:
		$CanvasLayer/front/wrong.visible=true

func _on_y_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
		if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
			$CanvasLayer/Panel.visible=false
			$CanvasLayer/Y.visible= false
			$CanvasLayer/Button.visible=true


func _on_button_pressed() -> void:
	$CanvasLayer/Panel.visible= true
	$CanvasLayer/Y.visible= true
	$CanvasLayer/Button.visible=false


func _on_addsarah_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			$CanvasLayer/home/sarahpage.visible=true
			$CanvasLayer/home/nancypage.visible=false
			$CanvasLayer/home/pic.visible=false
			$CanvasLayer/home/cx.visible=false


func _on_sarahpage_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			$CanvasLayer/home/pic2.visible=true
			$CanvasLayer/home/cx.visible=true


func _on_evidence_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			$CanvasLayer/Panel/Label.visible=true
			
func _on_button_2_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main.tscn")
