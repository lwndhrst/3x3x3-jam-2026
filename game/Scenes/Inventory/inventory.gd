extends Node2D


@onready var items: Node = $Items


const ITEM = preload("uid://dqgvcr46u44ur")
const GRID_SIZE = Vector2i(8, 8)
const CELL_SIZE = Vector2(32, 32)
const CELL_OFFSET = 0.5 * CELL_SIZE


var grid_occupation: Array[bool] = []


func _coords_to_array_index(coords: Vector2i) -> int:
	return coords.y * GRID_SIZE.x + coords.x


func _add_item() -> Node2D:
	var item = ITEM.instantiate()
	items.add_child(item)
	item.drag_signal.connect(_on_drag)
	return item


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	grid_occupation.resize(GRID_SIZE.x * GRID_SIZE.y)
	grid_occupation.fill(false)
	
	var item1 = _add_item()
	var item1_coords = Vector2(0, 0)
	item1.position = item1_coords * CELL_SIZE + CELL_OFFSET
	grid_occupation[_coords_to_array_index(item1_coords)] = true
	
	var item2 = _add_item()
	var item2_coords = Vector2(1, 1)
	item2.position = item2_coords * CELL_SIZE + CELL_OFFSET
	grid_occupation[_coords_to_array_index(item2_coords)] = true



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func _on_drag(item: Node2D) -> void:	
	# snap to grid on drag finish
	if !item.dragging:
		var cell_coords = floor(item.position / CELL_SIZE)
		var cell_index = _coords_to_array_index(cell_coords)
		
		# TODO: multi-cell blocks
		# make sure target cells are not occupied
		if grid_occupation[cell_index]:
			print("invalid move, resetting item to original position")
			item.position = item.position_before_drag
			return
		
		item.position = cell_coords * CELL_SIZE + CELL_OFFSET
		grid_occupation[cell_index] = true
		
		var prev_cell_coords = floor(item.position_before_drag / CELL_SIZE)
		grid_occupation[_coords_to_array_index(prev_cell_coords)] = false
		
		# print(grid_occupation)
