extends Node2D

signal drag_signal

var dragging = false

func _ready() -> void:
	drag_signal.connect(_on_drag)

func _process(_delta: float) -> void:
	if dragging:
		self.position = get_viewport().get_mouse_position()

func _on_drag():
	dragging = !dragging

func _on_area_2d_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			emit_signal("drag_signal")
		elif event.button_index == MOUSE_BUTTON_LEFT and !event.pressed:
			emit_signal("drag_signal")
