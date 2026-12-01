extends Node2D


signal drag_signal(item: Node2D)


var dragging = false
var global_position_before_drag = Vector2(0, 0)


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if dragging:
		self.global_position = get_viewport().get_mouse_position()


func _on_area_2d_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			global_position_before_drag = self.global_position
			dragging = true
			# emit_signal("drag_signal", self)
		elif event.button_index == MOUSE_BUTTON_LEFT and !event.pressed:
			if dragging:
				dragging = false
				emit_signal("drag_signal", self)
