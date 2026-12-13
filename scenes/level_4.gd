extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$CanvasLayer/Panel/lav.visible=false
	$CanvasLayer/Panel/choco.visible=false
	$CanvasLayer/Panel/paper.visible=false
	$fridgeopen.visible=false
	$fridgeempty.visible=false
	$binempty.visible=false
	$binopen.visible=false
	$CanvasLayer/end.visible=false
	$CanvasLayer/paper.visible=false
	$CanvasLayer/x.visible=false
	$CanvasLayer/Button.visible=false
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_x_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
		if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
			$CanvasLayer/paper.visible=false
			$CanvasLayer/x.visible=false
			$CanvasLayer/Button.visible=false


func _on_y_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
			$CanvasLayer/Panel.visible=false
			$CanvasLayer/Y.visible= false
			$CanvasLayer/Button.visible=true
			
func _on_button_2_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main.tscn")


func _on_button_pressed() -> void:
	$CanvasLayer/Panel.visible= true
	$CanvasLayer/Y.visible= true


func _on_win_body_entered(body: Node2D) -> void:
	if body.name== "mc":
		if $CanvasLayer/Panel/lav.visible and $CanvasLayer/Panel/choco.visible and $CanvasLayer/Panel/paper.visible:
			$CanvasLayer/end.visible = true
		else:
			$CanvasLayer/fail.visible = true


func _on_fridgeclose_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		$fridgeopen.visible=true
		$fridgeclose.visible=false

func _on_fridgeopen_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			$fridgeempty.visible=true
			$fridgeopen.visible=false
			$fridgeclose.visible=false
			$CanvasLayer/Panel/choco.visible=true


func _on_lav_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		$lav.visible=false
		$CanvasLayer/Panel/lav.visible=true


func _on_bin_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
			$binopen.visible=true

func _on_binopen_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			$binempty.visible=true
			$CanvasLayer/Panel/paper.visible=true
			$CanvasLayer/paper.visible=true
			$CanvasLayer/x.visible=true
