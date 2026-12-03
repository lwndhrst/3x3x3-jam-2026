extends Node2D


signal drag_signal(item: Node2D)


@onready var collision_shape_2d: CollisionShape2D = $Area2D/CollisionShape2D
@onready var sprite_2d: Sprite2D = $Area2D/Sprite2D


var occupied_coords: Array[Vector2] = []
var is_new: bool = true
var base_damage: int = 1


enum ItemType {
	_1x1 = 0,
	_1x3 = 1,
	_3x1 = 2,
	_3x3 = 3,
}


var loot_table = {
	"easy":   [
		[ItemType._1x1, 0.6],
		[ItemType._1x3, 0.2],
		[ItemType._3x1, 0.2],
		[ItemType._3x3, 0],
	],
	"normal":   [
		[ItemType._1x1, 0.2],
		[ItemType._1x3, 0.4],
		[ItemType._3x1, 0.4],
		[ItemType._3x3, 0],
	],
	"boss":   [
		[ItemType._1x1, 0],
		[ItemType._1x3, 0.4],
		[ItemType._3x1, 0.4],
		[ItemType._3x3, 0.2],
	],
}


const COLLISION_RECT_1X1 = preload("res://Scenes/Inventory/collision_rect_1x1.tres")
const COLLISION_RECT_1X3 = preload("res://Scenes/Inventory/collision_rect_1x3.tres")
const COLLISION_RECT_3X1 = preload("res://Scenes/Inventory/collision_rect_3x1.tres")
const COLLISION_RECT_3X3 = preload("res://Scenes/Inventory/collision_rect_3x3.tres")


const SPRITE_1X1 = preload("res://Sprites/Inventory/Items/placeholder_1x1.png")
const SPRITE_1X3 = preload("res://Sprites/Inventory/Items/placeholder_1x3.png")
const SPRITE_3X1 = preload("res://Sprites/Inventory/Items/placeholder_3x1.png")
const SPRITE_3X3 = preload("res://Sprites/Inventory/Items/placeholder_3x3.png")


var dragging = false
var global_position_before_drag = Vector2(0, 0)


func set_type(type: ItemType) -> void:
	match type:
		ItemType._1x1:
			collision_shape_2d.shape = COLLISION_RECT_1X1
			sprite_2d.texture = SPRITE_1X1
			occupied_coords = [Vector2(0, 0)]
		ItemType._1x3:
			collision_shape_2d.shape = COLLISION_RECT_1X3
			sprite_2d.texture = SPRITE_1X3
			occupied_coords = [Vector2(0, -1), Vector2(0, 0), Vector2(0, 1)]
		ItemType._3x1:
			collision_shape_2d.shape = COLLISION_RECT_3X1
			sprite_2d.texture = SPRITE_3X1
			occupied_coords = [Vector2(-1, 0), Vector2(0, 0), Vector2(1, 0)]
		ItemType._3x3:
			collision_shape_2d.shape = COLLISION_RECT_3X3
			sprite_2d.texture = SPRITE_3X3
			occupied_coords = [Vector2(-1, -1), Vector2(-1, 0), Vector2(-1, 1), Vector2(0, 1), Vector2(1, 1), Vector2(1, 0), Vector2(1, -1), Vector2(0, -1), Vector2(0, 0)]


func randomize_type(prev_stage_difficulty: String) -> void:
	var rng = RandomNumberGenerator.new()
	var val = rng.randf_range(0, 1)
	var acc = 0
	
	for pair in loot_table[prev_stage_difficulty]:
		var type = pair[0]
		var prob = pair[1]
		if val > acc + prob:
			acc += prob
		else:
			set_type(type)
			break


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var rng = RandomNumberGenerator.new()
	var item_type = rng.randi_range(0, 3)
	set_type(item_type)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if dragging:
		self.global_position = get_viewport().get_mouse_position()


func _on_area_2d_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			global_position_before_drag = self.global_position
			if !dragging:
				dragging = true
				emit_signal("drag_signal", self)
		elif event.button_index == MOUSE_BUTTON_LEFT and !event.pressed:
			if dragging:
				dragging = false
				emit_signal("drag_signal", self)
