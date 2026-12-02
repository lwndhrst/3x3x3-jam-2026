extends Node


@onready var inventory: Node2D = $UI/Inventory
@onready var map: Node2D = $UI/Map
@onready var world: Node2D = $World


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


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	match current_state:
		State.TurnPlayer:
			# player attack animation
			# compute damage dealt and hp healed based on inventory
			# display damage and heal amounts
			# check if enemies are still alive
			#   yes: enemy turn(s)
			#   no:  inventory with new selection of 3 items or game end
			pass
		State.TurnEnemy:
			# go through enemies left to right, for each:
			#   enemy attack animation
			#   compute damage dealt and hp healed based
			#   display damage and heal amounts
			#   check if player is still alive
			#     yes: player turn
			#     no:  game over
			pass
		State.GameOver:
			# display game over screen
			pass


func _on_inventory_continue() -> void:
	inventory.hide_items()
	inventory.hide()
	
	current_state = State.Map
	map.show()


func _on_stage_type_selected(type: String) -> void:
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
