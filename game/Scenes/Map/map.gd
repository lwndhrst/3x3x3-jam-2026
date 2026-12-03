extends Node2D
signal stage_type_selected(type:String)

@onready var sound: Node = $"../../Sound"
@onready var column_1: Control = $Column1
@onready var column_2: Control = $Column2
@onready var column_3: Control = $Column3
@onready var column_4: Control = $Column4
@onready var column_5: Control = $Column5
@onready var column_6: Control = $Column6

var current_stage : String = "1-1"

var texture_dict : Dictionary = {
	"Easy1":"uid://bugj6syqosw2c",
	"Easy2":"uid://bjhar8trn58wl",
	"Easy3":"uid://cdxp3dm8ueu6v",
	"Easy4":"uid://fs2drdovd5lu",
	"Normal1":"uid://b45md75aedn3i",
	"Normal2":"uid://70sjugg6up20",
	"Normal3":"uid://8bd4xft7j70a",
	"Normal4":"uid://b05x75002hwv5",
	"Hard1":"uid://lqdaeycdvf5n",
	"Hard2":"uid://c878udtf3e4rj",
	"Hard3":"uid://wyhroxx3do42",
	"Hard4":"uid://cl87g770yr73a",
}

var easy_array : Array 
var normal_array : Array 
var boss_array : Array = ["6-1"]


func _ready() -> void:
	for child in column_1.get_children():
		child.pressed.connect(is_pressed.bind(child))
		child.mouse_entered.connect(is_hovered)
		easy_array.append(str(child.name))
	
	for child in column_2.get_children():
		child.pressed.connect(is_pressed.bind(child))
		child.mouse_entered.connect(is_hovered)
	
	for child in column_3.get_children():
		child.pressed.connect(is_pressed.bind(child))
		child.mouse_entered.connect(is_hovered)
	
	for child in column_4.get_children():
		child.pressed.connect(is_pressed.bind(child))
		child.mouse_entered.connect(is_hovered)
	
	for child in column_5.get_children():
		child.pressed.connect(is_pressed.bind(child))
		child.mouse_entered.connect(is_hovered)
	
	for child in column_6.get_children():
		child.pressed.connect(is_pressed.bind(child))
		child.mouse_entered.connect(is_hovered)
		boss_array.append(str(child.name))
	
	randomize_difficulties()
	print(easy_array)
	print(normal_array)

func _process(_delta: float) -> void:
	pass

func check_diff(stage:String) -> String:
	if easy_array.has(stage):
		return "easy"
	elif normal_array.has(stage):
		return "normal"
	elif boss_array.has(stage):
		return "boss"
	else:
		return "none"


func randomize_difficulties():
	easy_array = easy_array.slice(0, 1)
	normal_array.clear()
	
	for child in column_2.get_children():
		var rando = randi_range(0, 3)
		match rando:
			0:#easy
				child.texture_normal = load(texture_dict.get("Easy1"))
				child.texture_pressed = load(texture_dict.get("Easy4"))
				child.texture_hover = load(texture_dict.get("Easy2"))
				child.texture_disabled = load(texture_dict.get("Easy3"))
				easy_array.append(str(child.name))
			1:#easy
				child.texture_normal = load(texture_dict.get("Easy1"))
				child.texture_pressed = load(texture_dict.get("Easy4"))
				child.texture_hover = load(texture_dict.get("Easy2"))
				child.texture_disabled = load(texture_dict.get("Easy3"))
				easy_array.append(str(child.name))
			2:#easy
				child.texture_normal = load(texture_dict.get("Easy1"))
				child.texture_pressed = load(texture_dict.get("Easy4"))
				child.texture_hover = load(texture_dict.get("Easy2"))
				child.texture_disabled = load(texture_dict.get("Easy3"))
				easy_array.append(str(child.name))
			3:#normal
				child.texture_normal = load(texture_dict.get("Normal1"))
				child.texture_pressed = load(texture_dict.get("Normal4"))
				child.texture_hover = load(texture_dict.get("Normal2"))
				child.texture_disabled = load(texture_dict.get("Normal3"))
				normal_array.append(str(child.name))
	for child in column_3.get_children():
		var rando = randi_range(0, 2)
		match rando:
			0:#easy
				child.texture_normal = load(texture_dict.get("Easy1"))
				child.texture_pressed = load(texture_dict.get("Easy4"))
				child.texture_hover = load(texture_dict.get("Easy2"))
				child.texture_disabled = load(texture_dict.get("Easy3"))
				easy_array.append(str(child.name))
			1:#easy
				child.texture_normal = load(texture_dict.get("Easy1"))
				child.texture_pressed = load(texture_dict.get("Easy4"))
				child.texture_hover = load(texture_dict.get("Easy2"))
				child.texture_disabled = load(texture_dict.get("Easy3"))
				easy_array.append(str(child.name))
			2:#normal
				child.texture_normal = load(texture_dict.get("Normal1"))
				child.texture_pressed = load(texture_dict.get("Normal4"))
				child.texture_hover = load(texture_dict.get("Normal2"))
				child.texture_disabled = load(texture_dict.get("Normal3"))
				normal_array.append(str(child.name))
	for child in column_4.get_children():
		var rando = randi_range(1, 2)
		match rando:
			1:#easy
				child.texture_normal = load(texture_dict.get("Easy1"))
				child.texture_pressed = load(texture_dict.get("Easy4"))
				child.texture_hover = load(texture_dict.get("Easy2"))
				child.texture_disabled = load(texture_dict.get("Easy3"))
				easy_array.append(str(child.name))
			2:#normal
				child.texture_normal = load(texture_dict.get("Normal1"))
				child.texture_pressed = load(texture_dict.get("Normal4"))
				child.texture_hover = load(texture_dict.get("Normal2"))
				child.texture_disabled = load(texture_dict.get("Normal3"))
				normal_array.append(str(child.name))
	for child in column_5.get_children():
		var rando = randi_range(0, 2)
		match rando:
			0:#easy
				child.texture_normal = load(texture_dict.get("Easy1"))
				child.texture_pressed = load(texture_dict.get("Easy4"))
				child.texture_hover = load(texture_dict.get("Easy2"))
				child.texture_disabled = load(texture_dict.get("Easy3"))
				easy_array.append(str(child.name))
			1:#normal
				child.texture_normal = load(texture_dict.get("Normal1"))
				child.texture_pressed = load(texture_dict.get("Normal4"))
				child.texture_hover = load(texture_dict.get("Normal2"))
				child.texture_disabled = load(texture_dict.get("Normal3"))
				normal_array.append(str(child.name))
			2:#normal
				child.texture_normal = load(texture_dict.get("Normal1"))
				child.texture_pressed = load(texture_dict.get("Normal4"))
				child.texture_hover = load(texture_dict.get("Normal2"))
				child.texture_disabled = load(texture_dict.get("Normal3"))
				normal_array.append(str(child.name))


func re_enable_all():
	for stage in column_2.get_children():
		stage.disabled = false
	for stage in column_3.get_children():
		stage.disabled = false
	for stage in column_4.get_children():
		stage.disabled = false
	for stage in column_5.get_children():
		stage.disabled = false
	for stage in column_6.get_children():
		stage.disabled = false

func disable_column(column:int):
	match column:
		1:
			for child in column_1.get_children():
				child.disabled = true
		2:
			for child in column_2.get_children():
				child.disabled = true
		3:
			for child in column_3.get_children():
				child.disabled = true
		4:
			for child in column_4.get_children():
				child.disabled = true
		5:
			for child in column_5.get_children():
				child.disabled = true
		6:
			for child in column_6.get_children():
				child.disabled = true

func enable_column(column:int):
	match column:
		1:
			for child in column_1.get_children():
				child.disabled = false
		2:
			for child in column_2.get_children():
				child.disabled = false
		3:
			for child in column_3.get_children():
				child.disabled = false
		4:
			for child in column_4.get_children():
				child.disabled = false
		5:
			for child in column_5.get_children():
				child.disabled = false
		6:
			for child in column_6.get_children():
				child.disabled = false

func is_pressed(button):
	#
	sound.play_sound("UI_press","None")
	current_stage = button.name
	#
	match button.get_parent().name:
		"Column1":
			disable_column(1)
			enable_column(2)
		"Column2":
			disable_column(2)
			enable_column(3)
		"Column3":
			disable_column(3)
			enable_column(4)
		"Column4":
			disable_column(4)
			enable_column(5)
		"Column5":
			disable_column(5)
			enable_column(6)
		"Column6":
			disable_column(6)
			enable_column(1)
	
	#signals
	if easy_array.has(button.name):
		emit_signal("stage_type_selected","easy")
	elif normal_array.has(button.name):
		emit_signal("stage_type_selected","normal")
	elif boss_array.has(button.name):
		emit_signal("stage_type_selected","boss")
	else:
		emit_signal("stage_type_selected","Error: None")
	#

func is_hovered() -> void:
	sound.play_sound("UI_hover","None")

func _on_stage_type_selected(type: String) -> void:
	print(type)
