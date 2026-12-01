extends Node2D


@onready var items: Node = $Items


const ITEM = preload("uid://dqgvcr46u44ur")
const GRID_SIZE = Vector2(8, 8)
const CELL_SIZE = Vector2(32, 32)


func _add_item() -> Node2D:
	var item = ITEM.instantiate()
	items.add_child(item)
	item.drag_signal.connect(_on_drag)
	return item


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var item1 = _add_item()
	item1.position = Vector2(0.5, 0.5) * CELL_SIZE
	
	var item2 = _add_item()
	item2.position = Vector2(1.5, 0.5) * CELL_SIZE


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func _on_drag(node: Node2D) -> void:
	# snap to grid on drag finish
	if !node.dragging:
		var cell_coords = floor(node.position / CELL_SIZE)
		node.position = (cell_coords + Vector2(0.5, 0.5)) * CELL_SIZE
