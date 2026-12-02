extends Node2D

@onready var column_2: Control = $Column2
@onready var column_3: Control = $Column3
@onready var column_4: Control = $Column4
@onready var column_5: Control = $Column5
@onready var column_6: Control = $Column6

var current_column
var current_stage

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

var easy_dict : Dictionary 
var normal_dict : Dictionary 


func _ready() -> void:
	randomize_difficulties()



func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("ui_accept"):
		randomize_difficulties()
		pass
	pass

func randomize_difficulties():
	for child in column_2.get_children():
		var rando = randi_range(0, 3)
		match rando:
			0:#easy
				child.texture_normal = load(texture_dict.get("Easy1"))
				child.texture_pressed = load(texture_dict.get("Easy4"))
				child.texture_hover = load(texture_dict.get("Easy2"))
				child.texture_disabled = load(texture_dict.get("Easy3"))
			1:#easy
				child.texture_normal = load(texture_dict.get("Easy1"))
				child.texture_pressed = load(texture_dict.get("Easy4"))
				child.texture_hover = load(texture_dict.get("Easy2"))
				child.texture_disabled = load(texture_dict.get("Easy3"))
			2:#easy
				child.texture_normal = load(texture_dict.get("Easy1"))
				child.texture_pressed = load(texture_dict.get("Easy4"))
				child.texture_hover = load(texture_dict.get("Easy2"))
				child.texture_disabled = load(texture_dict.get("Easy3"))
			3:#normal
				child.texture_normal = load(texture_dict.get("Normal1"))
				child.texture_pressed = load(texture_dict.get("Normal4"))
				child.texture_hover = load(texture_dict.get("Normal2"))
				child.texture_disabled = load(texture_dict.get("Normal3"))
	for child in column_3.get_children():
		var rando = randi_range(0, 2)
		match rando:
			0:#easy
				child.texture_normal = load(texture_dict.get("Easy1"))
				child.texture_pressed = load(texture_dict.get("Easy4"))
				child.texture_hover = load(texture_dict.get("Easy2"))
				child.texture_disabled = load(texture_dict.get("Easy3"))
			1:#easy
				child.texture_normal = load(texture_dict.get("Easy1"))
				child.texture_pressed = load(texture_dict.get("Easy4"))
				child.texture_hover = load(texture_dict.get("Easy2"))
				child.texture_disabled = load(texture_dict.get("Easy3"))
			2:#normal
				child.texture_normal = load(texture_dict.get("Normal1"))
				child.texture_pressed = load(texture_dict.get("Normal4"))
				child.texture_hover = load(texture_dict.get("Normal2"))
				child.texture_disabled = load(texture_dict.get("Normal3"))
	for child in column_4.get_children():
		var rando = randi_range(1, 2)
		match rando:
			1:#easy
				child.texture_normal = load(texture_dict.get("Easy1"))
				child.texture_pressed = load(texture_dict.get("Easy4"))
				child.texture_hover = load(texture_dict.get("Easy2"))
				child.texture_disabled = load(texture_dict.get("Easy3"))
			2:#normal
				child.texture_normal = load(texture_dict.get("Normal1"))
				child.texture_pressed = load(texture_dict.get("Normal4"))
				child.texture_hover = load(texture_dict.get("Normal2"))
				child.texture_disabled = load(texture_dict.get("Normal3"))
	for child in column_5.get_children():
		var rando = randi_range(0, 2)
		match rando:
			0:#easy
				child.texture_normal = load(texture_dict.get("Easy1"))
				child.texture_pressed = load(texture_dict.get("Easy4"))
				child.texture_hover = load(texture_dict.get("Easy2"))
				child.texture_disabled = load(texture_dict.get("Easy3"))
			1:#normal
				child.texture_normal = load(texture_dict.get("Normal1"))
				child.texture_pressed = load(texture_dict.get("Normal4"))
				child.texture_hover = load(texture_dict.get("Normal2"))
				child.texture_disabled = load(texture_dict.get("Normal3"))
			2:#normal
				child.texture_normal = load(texture_dict.get("Normal1"))
				child.texture_pressed = load(texture_dict.get("Normal4"))
				child.texture_hover = load(texture_dict.get("Normal2"))
				child.texture_disabled = load(texture_dict.get("Normal3"))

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
