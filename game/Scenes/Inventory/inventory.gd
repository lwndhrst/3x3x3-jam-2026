extends Node2D


@onready var items: Node = $Items


const ITEM = preload("uid://dqgvcr46u44ur")
const GRID_SIZE = Vector2i(8, 8)
const CELL_SIZE = Vector2i(32, 32)


func _add_item() -> Node2D:
	var item = ITEM.instantiate()
	items.add_child(item)
	item.drag_signal.connect(_on_drag)
	return item


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var _item1 = _add_item()
	var item2 = _add_item()
	item2.position.x += 300


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func _on_drag(node: Node2D) -> void:
	# snap to grid on drag finish
	if !node.dragging:
		var cell_coords = Vector2i(node.position) / CELL_SIZE
		node.position = cell_coords * CELL_SIZE
