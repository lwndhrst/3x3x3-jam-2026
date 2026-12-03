extends Node


@onready var story: AnimatedSprite2D = $Story
@onready var inventory: Node2D = $UI/Inventory
@onready var map: Node2D = $UI/Map
@onready var world: Node2D = $World
@onready var sound: Node = $Sound


@onready var menu_main: Node2D = $UI/Menu/MainMenu
@onready var menu_game_over: Node2D = $UI/Menu/GameOver


@onready var speed_buttons: Node2D = $UI/SpeedButtons
@onready var speed_x1: TextureButton = $UI/SpeedButtons/SpeedX1
@onready var speed_x2: TextureButton = $UI/SpeedButtons/SpeedX2
@onready var speed_x3: TextureButton = $UI/SpeedButtons/SpeedX3


@onready var slot_player: Node2D = $World/Slot1
@onready var slot_enemy_1: Node2D = $World/Slot2
@onready var slot_enemy_2: Node2D = $World/Slot3
@onready var slot_enemy_3: Node2D = $World/Slot4


@onready var turn_indicator_player: AnimatedSprite2D = $World/Slot1/TurnIndicator
@onready var turn_indicator_enemy_1: AnimatedSprite2D = $World/Slot2/TurnIndicator
@onready var turn_indicator_enemy_2: AnimatedSprite2D = $World/Slot3/TurnIndicator
@onready var turn_indicator_enemy_3: AnimatedSprite2D = $World/Slot4/TurnIndicator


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
var prev_stage_difficulty = "easy"
var current_floor = 0
var is_boss_fight = false


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	inventory.continue_signal.connect(_on_inventory_continue)
	map.stage_type_selected.connect(_on_stage_type_selected)
	
	_player = slot_player.get_child(0)
	_player.player_died.connect(_on_player_died)
	
	_enemy_1 = slot_enemy_1.get_child(0)
	_enemy_2 = slot_enemy_2.get_child(0)
	_enemy_3 = slot_enemy_3.get_child(0)
	
	menu_main.get_child(0).pressed.connect(_on_start_pressed)
	menu_main.get_child(0).mouse_entered.connect(_on_start_hovered)
	
	menu_game_over.get_child(0).pressed.connect(_on_main_menu_pressed)
	menu_game_over.get_child(0).mouse_entered.connect(_on_main_menu_hovered)
	
	story.get_child(0).pressed.connect(_on_intro_cutscene_skipped)
	story.get_child(0).mouse_entered.connect(_on_skip_cutscene_hovered)
	story.animation_finished.connect(_on_intro_cutscene_finished)
	
	speed_x1.toggled.connect(_on_speed_x1_toggled)
	speed_x2.toggled.connect(_on_speed_x2_toggled)
	speed_x3.toggled.connect(_on_speed_x3_toggled)
	
	menu_main.show()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func _on_speed_x1_toggled(toggled_on: bool) -> void:
	if toggled_on:
		speed_x2.set_pressed_no_signal(false)
		speed_x3.set_pressed_no_signal(false)
		
		speed_x1.disabled = true
		speed_x2.disabled = false
		speed_x3.disabled = false
		
		Engine.time_scale = 1


func _on_speed_x2_toggled(toggled_on: bool) -> void:
	if toggled_on:
		speed_x1.set_pressed_no_signal(false)
		speed_x3.set_pressed_no_signal(false)
		
		speed_x1.disabled = false
		speed_x2.disabled = true
		speed_x3.disabled = false
		
		Engine.time_scale = 2


func _on_speed_x3_toggled(toggled_on: bool) -> void:
	if toggled_on:
		speed_x1.set_pressed_no_signal(false)
		speed_x2.set_pressed_no_signal(false)
		
		speed_x1.disabled = false
		speed_x2.disabled = false
		speed_x3.disabled = true
		
		Engine.time_scale = 4


func _on_start_pressed() -> void:
	sound.play_sound("UI_press","None")
	menu_main.hide()
	
	_player.update_health(0, _player.max_health)
	_player.is_alive = true
	
	inventory.clear()
	
	map.randomize_difficulties()
	map.enable_column(1)
	for i in range(2, 7):
		map.disable_column(i)
	
	prev_stage_difficulty = "easy"
	current_floor = 0
	is_boss_fight = false
	
	story.show()
	story.play("default")
	story.get_child(0).show()

func _on_start_hovered() -> void:
	sound.play_sound("UI_hover","None")
	pass

func _on_main_menu_pressed() -> void:
	sound.play_sound("UI_press","None")
	story.hide()
	menu_game_over.hide()
	menu_main.show()
	

func _on_main_menu_hovered() -> void:
	sound.play_sound("UI_hover","None")


func _on_intro_cutscene_skipped() -> void:
	sound.play_sound("UI_press","None")
	story.stop()
	_on_intro_cutscene_finished()

func _on_skip_cutscene_hovered() -> void:
	sound.play_sound("UI_hover","None")
	pass

func _on_intro_cutscene_finished() -> void:
	story.hide()
	inventory.open(prev_stage_difficulty)
	speed_buttons.hide()


func _on_inventory_continue() -> void:
	inventory.close()
	speed_buttons.show()
	
	current_state = State.Map
	map.show()


func _on_stage_type_selected(type: String) -> void:
	var enemy_pools = [
		{ # floor 0
			"easy": _enemy_1.easy_skelly_enemies,
			"normal": _enemy_1.normal_skelly_enemies,
			"boss": _enemy_1.skelly_boss,
		},
		{ # floor 1
			"easy": _enemy_1.easy_angel_enemies,
			"normal": _enemy_1.normal_angel_enemies,
			"boss": _enemy_1.angel_boss,
		},
		{ # floor 2
			"easy": _enemy_1.boss_enemies,
			"normal": _enemy_1.boss_enemies,
			"boss": _enemy_1.boss_enemies,
		},
	]
	
	if type == "boss":
		_enemy_1.change_enemy_to(enemy_pools[current_floor]["easy"].pick_random())
		_enemy_2.change_enemy_to(enemy_pools[current_floor]["normal"].pick_random())
		_enemy_3.change_enemy_to(enemy_pools[current_floor]["boss"].pick_random())
		is_boss_fight = true
	else:
		_enemy_1.change_enemy_to(enemy_pools[current_floor][type].pick_random())
		_enemy_2.change_enemy_to(enemy_pools[current_floor][type].pick_random())
		_enemy_3.change_enemy_to(enemy_pools[current_floor][type].pick_random())
		is_boss_fight = false
	
	map.hide()
	
	prev_stage_difficulty = type
	current_state = State.TurnPlayer
	world.show()
	
	_run_player_turn()


func _on_player_died() -> void:
	print("deadge")
	await get_tree().create_timer(1).timeout
	world.hide()
	
	story.get_child(0).hide()
	story.show()
	story.play("lose")
	
	menu_game_over.show()


func _run_player_turn() -> void:
	# player attack animation
	# compute damage dealt and hp healed based on inventory
	# display damage and heal amounts
	# check if enemies are still alive
	#   yes: enemy turn(s)
	#   no:  inventory with new selection of 3 items or game end
	turn_indicator_player.show()
	await get_tree().create_timer(0.5).timeout
	
	var player_damage = inventory.player_damage
	var player_healing = inventory.player_healing
	
	_player.update_health(0, player_healing)
	
	if _enemy_1.is_alive:
		_player.attack(0.2)
		_enemy_1.get_attacked(0.2)
		_enemy_1.update_health(player_damage)
		if !_enemy_1.is_alive:
			await get_tree().create_timer(1).timeout
	elif _enemy_2.is_alive:
		_player.attack(0.2)
		_enemy_2.get_attacked(0.2)
		_enemy_2.update_health(player_damage)
		if !_enemy_2.is_alive:
			await get_tree().create_timer(1).timeout
	elif _enemy_3.is_alive:
		_player.attack(0.2)
		_enemy_3.get_attacked(0.2)
		_enemy_3.update_health(player_damage)
		if !_enemy_3.is_alive:
			await get_tree().create_timer(1).timeout
	else:
		world.hide()
		
		if is_boss_fight:
			if current_floor == 1:
				# player won, play cutscene
				world.hide()
				
				story.get_child(0).hide()
				story.show()
				story.play("win")
				
				menu_game_over.show()
				return
			
			map.randomize_difficulties()
			current_floor += 1
			is_boss_fight = false
		
		current_state = State.Inventory
		inventory.open(prev_stage_difficulty)
		speed_buttons.hide()
		return
	
	await get_tree().create_timer(0.5).timeout
	turn_indicator_player.hide()
	
	if _player.is_alive:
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
		turn_indicator_enemy_1.show()
		await get_tree().create_timer(0.5).timeout
		_enemy_1.attack(0.2)
		_player.get_attacked(0.2)
		_player.update_health(_enemy_1.damage)
		await get_tree().create_timer(0.5).timeout
		turn_indicator_enemy_1.hide()
	
	if _enemy_2.is_alive and _player.is_alive:
		turn_indicator_enemy_2.show()
		await get_tree().create_timer(0.5).timeout
		_enemy_2.attack(0.2)
		_player.get_attacked(0.2)
		_player.update_health(_enemy_2.damage)
		await get_tree().create_timer(0.5).timeout
		turn_indicator_enemy_2.hide()
	
	if _enemy_3.is_alive and _player.is_alive:
		turn_indicator_enemy_3.show()
		await get_tree().create_timer(0.5).timeout
		_enemy_3.attack(0.2)
		_player.get_attacked(0.2)
		_player.update_health(_enemy_3.damage)
		await get_tree().create_timer(0.5).timeout
		turn_indicator_enemy_3.hide()
	
	if _player.is_alive:
		_run_player_turn()
