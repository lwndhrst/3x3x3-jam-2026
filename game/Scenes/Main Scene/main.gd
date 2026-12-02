extends Node


@onready var inventory: Node2D = $UI/Inventory
@onready var map: Node2D = $UI/Map
@onready var world: Node2D = $World


@onready var slot_player: Node2D = $World/Slot1
@onready var slot_enemy_1: Node2D = $World/Slot2
@onready var slot_enemy_2: Node2D = $World/Slot3
@onready var slot_enemy_3: Node2D = $World/Slot4


var _player
var _enemy_1
var _enemy_2
var _enemy_3


enum State {
	Inventory = 0,
	Map = 1,
	TurnPlayer = 2,
	TurnEnemy = 3,
	GameOver = 4,
}


var current_state = State.Inventory


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	inventory.continue_signal.connect(_on_inventory_continue)
	map.stage_type_selected.connect(_on_stage_type_selected)
	
	_player = slot_player.get_child(0)
	_player.player_died.connect(_on_player_died)
	
	_enemy_1 = slot_enemy_1.get_child(0)
	_enemy_2 = slot_enemy_2.get_child(0)
	_enemy_3 = slot_enemy_3.get_child(0)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func _on_inventory_continue() -> void:
	inventory.hide_items()
	inventory.hide()
	
	current_state = State.Map
	map.show()


func _on_stage_type_selected(type: String) -> void:
	# TODO: spawn enemies based on selected stage type
	match type:
		"easy":
			pass
		"normal":
			pass
		"boss":
			pass
	
	map.hide()
	
	current_state = State.TurnPlayer
	world.show()
	
	_run_player_turn()


func _on_player_died() -> void:
	print("deadge")


func _run_player_turn() -> void:
	# player attack animation
	# compute damage dealt and hp healed based on inventory
	# display damage and heal amounts
	# check if enemies are still alive
	#   yes: enemy turn(s)
	#   no:  inventory with new selection of 3 items or game end
	await get_tree().create_timer(0.5).timeout
	
	# TODO: compute player damage from inventory
	var player_damage = 5
	var player_healing = 1
	
	_player.update_health(0, player_healing)
	
	if _enemy_1.is_alive:
		_player.attack(0.2)
		_enemy_1.get_attacked(0.2)
		_enemy_1.update_health(player_damage)
	elif _enemy_2.is_alive:
		_player.attack(0.2)
		_enemy_2.get_attacked(0.2)
		_enemy_2.update_health(player_damage)
	elif _enemy_3.is_alive:
		_player.attack(0.2)
		_enemy_3.get_attacked(0.2)
		_enemy_3.update_health(player_damage)
	else:
		# TODO: open inventory with new selection of items
		print("everything is dead, sadge")
		return
	
	await get_tree().create_timer(1).timeout
	_run_enemy_turn()


func _run_enemy_turn() -> void:
	# go through enemies left to right, for each:
	#   enemy attack animation
	#   compute damage dealt and hp healed based
	#   display damage and heal amounts
	#   check if player is still alive
	#     yes: player turn
	#     no:  game over
	
	if _enemy_1.is_alive:
		await get_tree().create_timer(1).timeout
		_enemy_1.attack(0.2)
		_player.get_attacked(0.2)
		_player.update_health(_enemy_1.damage)
	
	if _enemy_2.is_alive and _player.is_alive:
		await get_tree().create_timer(1).timeout
		_enemy_2.attack(0.2)
		_player.get_attacked(0.2)
		_player.update_health(_enemy_2.damage)
	
	if _enemy_3.is_alive and _player.is_alive:
		await get_tree().create_timer(1).timeout
		_enemy_3.attack(0.2)
		_player.get_attacked(0.2)
		_player.update_health(_enemy_3.damage)
	
	await get_tree().create_timer(1).timeout
	_run_player_turn()
