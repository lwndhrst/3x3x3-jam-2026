extends Node2D


signal continue_signal


@onready var items: Node = $Items
@onready var new_items: Node2D = $NewItems


const ITEM = preload("res://Scenes/Inventory/item.tscn")


const GRID_SIZE = Vector2i(8, 8)
const CELL_SIZE = Vector2(32, 32)
const GRID_OFFSET = 0.5 * Vector2(GRID_SIZE) * CELL_SIZE
const CELL_OFFSET = 0.5 * CELL_SIZE


var grid_occupation: Array[bool] = []
var symmetry_horizontal = 0
var symmetry_vertical = 0
var symmetry_rotational = 0


func _generate_items() -> void:
	for i in range(3):
		var item = ITEM.instantiate()
		new_items.add_child(item, true)
		item.position = Vector2(i * 96 + 48, 48)
		item.drag_signal.connect(_on_drag)


func hide_items() -> void:
	for item in items.get_children():
		item.hide()


func show_items() -> void:
	for item in items.get_children():
		item.show()


func _coords_to_array_index(coords: Vector2i) -> int:
	return coords.y * GRID_SIZE.x + coords.x


func _validate_target_position(target_coords: Vector2, occupied_coords: Array[Vector2]) -> bool:
	for coords in occupied_coords:
		var cell_coords = target_coords + coords
		if cell_coords.x < 0 or cell_coords.x >= GRID_SIZE.x or cell_coords.y < 0 or cell_coords.y >= GRID_SIZE.y:
			print("cell coords out of bounds: %d, %d" % [cell_coords.x, cell_coords.y])
			return false
		
		var cell_index = _coords_to_array_index(cell_coords)
		if grid_occupation[cell_index]:
			print("cell already occupied: %d, %d" % [cell_coords.x, cell_coords.y])
			return false
	
	return true


func _compare_cells(coords_a: Vector2i, coords_b: Vector2i) -> bool:
	var cell_index_a = _coords_to_array_index(coords_a)
	var cell_index_b = _coords_to_array_index(coords_b)
	return grid_occupation[cell_index_a] and grid_occupation[cell_index_b]


func _compute_symmetry_scores() -> void:
	# horizontal symmetry score:
	# reflect along vertical axis and count overlapping cells
	# 0 1 2 3 | 4 5 6 7
	symmetry_horizontal = 0
	for y in range(GRID_SIZE.y):
		for x in range(GRID_SIZE.x >> 1):
			if _compare_cells(Vector2i(x, y), Vector2i(GRID_SIZE.x - x - 1, y)):
				symmetry_horizontal += 1
	
	# vertical symmetry score:
	# reflect along horizontal axis and count overlapping cells
	symmetry_vertical = 0
	for x in range(GRID_SIZE.x):
		for y in range(GRID_SIZE.y >> 1):
			if _compare_cells(Vector2i(x, y), Vector2i(x, GRID_SIZE.y - y - 1)):
				symmetry_vertical += 1
	
	# TODO: rotational symmetry


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	grid_occupation.resize(GRID_SIZE.x * GRID_SIZE.y)
	grid_occupation.fill(false)
	
	# TODO: regenerate items when entering inventory state
	_generate_items()
	
	# var item1 = _add_item()
	# var item1_coords = Vector2(1, 1)
	# item1.global_position = item1_coords * CELL_SIZE + CELL_OFFSET + position - GRID_OFFSET
	# for coords in item1.occupied_coords:
	# 	grid_occupation[_coords_to_array_index(item1_coords + coords)] = true
	
	# var item2 = _add_item()
	# var item2_coords = Vector2(2, 6)
	# item2.global_position = item2_coords * CELL_SIZE + CELL_OFFSET + position - GRID_OFFSET
	# for coords in item2.occupied_coords:
	# 	grid_occupation[_coords_to_array_index(item2_coords + coords)] = true
	
	# var item3 = _add_item()
	# var item3_coords = Vector2(6, 3)
	# item3.global_position = item3_coords * CELL_SIZE + CELL_OFFSET + position - GRID_OFFSET
	# for coords in item3.occupied_coords:
	# 	grid_occupation[_coords_to_array_index(item3_coords + coords)] = true


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func _on_drag(item: Node2D) -> void:
	# mark previous item cells as free on drag start
	if item.dragging and !item.is_new:
		var prev_cell_coords = floor(to_local(item.global_position_before_drag + GRID_OFFSET) / CELL_SIZE)
		for coords in item.occupied_coords:
			var cell_coords = prev_cell_coords + coords
			if !(cell_coords.x < 0 or cell_coords.x >= GRID_SIZE.x or cell_coords.y < 0 or cell_coords.y >= GRID_SIZE.y):
				grid_occupation[_coords_to_array_index(prev_cell_coords + coords)] = false
	
	# snap to grid on drag finish
	elif !item.dragging:
		var target_cell_coords = floor(to_local(item.global_position + GRID_OFFSET) / CELL_SIZE)
		if !_validate_target_position(target_cell_coords, item.occupied_coords):
			print("resetting item to original position")
			item.global_position = item.global_position_before_drag
			
			# mark previous item cells as occupied if reset
			var prev_cell_coords = floor(to_local(item.global_position_before_drag + GRID_OFFSET) / CELL_SIZE)
			for coords in item.occupied_coords:
				var cell_coords = prev_cell_coords + coords
				if !(cell_coords.x < 0 or cell_coords.x >= GRID_SIZE.x or cell_coords.y < 0 or cell_coords.y >= GRID_SIZE.y):
					grid_occupation[_coords_to_array_index(prev_cell_coords + coords)] = true
			
			return
		
		if item.is_new:
			item.is_new = false
			new_items.remove_child(item)
			items.add_child(item, true)
			
			# remove other new items as the player is only allowed to pick one
			for other_item in new_items.get_children():
				new_items.remove_child(other_item)
				other_item.queue_free()
		
		item.global_position = target_cell_coords * CELL_SIZE + CELL_OFFSET + position - GRID_OFFSET
		for coords in item.occupied_coords:
			grid_occupation[_coords_to_array_index(target_cell_coords + coords)] = true
		
		_compute_symmetry_scores()
		
		print("horizontal symmetry: %d" % symmetry_horizontal)
		print("vertical symmetry:   %d" % symmetry_vertical)
		
		# print(grid_occupation)


func _on_continue_button_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			emit_signal("continue_signal")
