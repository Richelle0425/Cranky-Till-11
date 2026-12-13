extends Node2D


var hand_cursor = preload("res://assets/CT11_cursorclicked.png")

# Called when the node enters the scene tree for the first time.
func _ready()->void:
	$CanvasLayer/nokey.visible = false
	$CanvasLayer/nokey/label/Timer.timeout.connect(_on_timer_timeout)
	$drawerkey.visible = false
	$leftdrawerempty.visible = false
	$CanvasLayer/Panel/key.visible = false
	$CanvasLayer/debt.visible = false
	$debtdrawer.visible = false
	$debtempty.visible= false
	$CanvasLayer/Panel/debt.visible = false
	$CanvasLayer/fail.visible=false
	$CanvasLayer/end.visible=false
	$CanvasLayer/Button.visible=false

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass
	
func change_cursor_hand():
	Input.set_custom_mouse_cursor(hand_cursor)
	
func change_cursor_back():
	Input.set_custom_mouse_cursor(null)

func _on_drawer_input_event(viewport, event, shape_idx):
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:	
		if $CanvasLayer/Panel/key.visible:
			$debtdrawer.visible=true
		else:
			$CanvasLayer/nokey.visible = true
			$CanvasLayer/nokey/label/Timer.start()


func _on_timer_timeout() -> void:
	$CanvasLayer/nokey.visible = false


func _on_leftdrawer_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		$leftdrawer.visible = false
		$drawerkey.visible = true


func _on_drawerkey_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			$drawerkey.visible = true
			$leftdrawerempty.visible = true
			$CanvasLayer/Panel/key.visible = true
			



func _on_debtdrawer_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			$CanvasLayer/debt.visible = true
			$debtempty.visible = true
			$CanvasLayer/Panel/debt.visible = true



func _on_x_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			$CanvasLayer/debt.visible = false


func _on_debtempty_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			$debtdrawer.visible = false
			$CanvasLayer/debt.visible = false

	


func _on_win_body_entered(body: Node2D) -> void:
	if body.name== "mc":
		if $CanvasLayer/Panel/debt.visible:
			$CanvasLayer/end.visible = true
		else:
			$CanvasLayer/fail.visible = true


func _on_y_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			$CanvasLayer/Panel.visible = false
			$CanvasLayer/Y.visible=false
			$CanvasLayer/Button.visible=true


func _on_button_pressed() -> void:
	$CanvasLayer/Panel.visible = true
	$CanvasLayer/Y.visible= true
	$CanvasLayer/Button.visible=false
	
func _on_button_2_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main.tscn")
	
