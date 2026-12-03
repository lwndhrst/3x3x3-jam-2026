extends Node2D

@onready var sound: Node = $"../../../Sound"
@onready var animation: Node2D = $Animation
@onready var enemy_body: AnimatedSprite2D = $Animation/EnemyBody
var slot_hp: TextureProgressBar

var enemy_types : Dictionary = {
	"Baylic":"uid://cihuid37tre3p",
	"Latyn":"uid://dldiihm5oe8pt",
	"Syin":"uid://ceghrj0hqm3at",
	"Phym":"uid://dxdbu115aibpw",
	"Seraciel":"uid://dr3rigad5k4ia",
	"Lesky":"uid://cqa8rotmcxpc0",
	"Sculby":"uid://budqvk2nvijuf",
	"Strubek":"uid://d0vvtua5oo0ek",
	"Skeletor":"uid://bup8ubmt1nhru",
	"Skuber the Twins":"uid://cb4jy7hukoc1s",
}
var all_enemies : Array = ["Baylic", "Latyn", "Syin", "Syin", "Phym", "Seraciel", "Lesky", "Sculby", "Strubek", "Skeletor", "Skuber the Twins"]
var skelly_enemies : Array = ["Lesky", "Sculby", "Strubek", "Skeletor", "Skuber the Twins"]
var angel_enemies : Array = ["Baylic", "Latyn", "Syin", "Phym", "Seraciel"]
var boss_enemies : Array = ["Skuber the Twins", "Seraciel"]
#Easy
var easy_skelly_enemies : Array = ["Sculby", "Lesky"]
var normal_skelly_enemies : Array = ["Skeletor", "Strubek"]
#Normal
var easy_angel_enemies : Array = ["Baylic", "Syin"]
var normal_angel_enemies : Array = ["Latyn", "Phym"]
#Boss
var skelly_boss : Array = ["Skuber the Twins"]
var angel_boss : Array = ["Seraciel"]


var max_health_dict : Dictionary = {
	"Sculby": 10,
	"Lesky": 8,
	"Strubek": 20,
	"Skeletor": 15,
	"Skuber the Twins": 80,
	
	"Baylic": 20,
	"Syin": 30,
	"Phym": 50,
	"Latyn": 40,
	"Seraciel": 160,
}


var damage_dict : Dictionary = {
	"Sculby": 2,
	"Lesky": 3,
	"Skeletor": 4,
	"Strubek": 4,
	"Skuber the Twins": 16,
	
	"Baylic": 4,
	"Syin": 8,
	"Phym": 6,
	"Latyn": 8,
	"Seraciel": 24,
}


# TODO: max health and damage by enemy type
var max_health = 0
var health = 0
var is_alive = false
var damage = 1


func update_health(incoming_damage: int, incoming_healing: int = 0) -> void:
	health = mini(health + incoming_healing, max_health)
	health = maxi(health - incoming_damage, 0)
	
	slot_hp.value = health
	
	if health == 0:
		is_alive = false
		
		# TODO: play death animation before hiding the slot
		await get_tree().create_timer(1).timeout
		get_parent().hide()


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	slot_hp = get_parent().get_child(1)
	slot_hp.max_value = health
	slot_hp.value = health


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func change_enemy_to(enemy_name: String = "None") -> void:
	if enemy_name == "None":
		get_parent().hide()
		is_alive = false
		return
	
	enemy_body.sprite_frames = load(enemy_types.get(enemy_name))
	get_parent().show()
	
	if not enemy_body.is_playing():
		enemy_body.play()
	
	max_health = max_health_dict[enemy_name]
	health = max_health
	slot_hp.max_value = max_health
	slot_hp.value = max_health
	
	damage = damage_dict[enemy_name]
	
	is_alive = true


func get_attacked(duration:float = 0.2):
	var tween : Tween = create_tween()
	var tween2 : Tween = create_tween()
	resize(0.2,false,0.2)
	tween.tween_property(enemy_body,"position",Vector2(10,0),0.1).set_trans(Tween.TRANS_BOUNCE)
	tween.tween_interval(duration)
	tween.tween_property(enemy_body,"position",Vector2(0,0),0.1).set_trans(Tween.TRANS_BOUNCE)
	tween2.tween_property(enemy_body,"visible",false,0.08)
	tween2.tween_property(enemy_body,"visible",true,0.08)
	tween2.tween_property(enemy_body,"visible",false,0.08)
	tween2.tween_property(enemy_body,"visible",true,0.08)
	tween2.tween_property(enemy_body,"visible",false,0.08)
	tween2.tween_property(enemy_body,"visible",true,0.08)
	match get_parent().name:
		"Slot2":
			sound.play_sound("Defend","Enemy1")
		"Slot3":
			sound.play_sound("Defend","Enemy2")
		"Slot4":
			sound.play_sound("Defend","Enemy3")

func attack(duration:float = 0.2):
	var tween : Tween = create_tween()
	tween.tween_property(enemy_body,"position",Vector2(-10,0),0.1).set_trans(Tween.TRANS_BOUNCE)
	tween.tween_interval(duration)
	tween.tween_property(enemy_body,"position",Vector2(0,0),0.1).set_trans(Tween.TRANS_BOUNCE)
	resize(0.2,true,0.2)
	match get_parent().name:
		"Slot2":
			sound.play_sound("Attack","Enemy1")
		"Slot3":
			sound.play_sound("Attack","Enemy2")
		"Slot4":
			sound.play_sound("Attack","Enemy3")

func resize(time:float = 0.2, up:bool = true, amount: float = 0.1) -> void:
	var tween : Tween = create_tween()
	match up:
		true:
			tween.tween_property(animation,"scale",Vector2(1.0+amount,1.0+amount),time/2).set_trans(Tween.TRANS_BOUNCE)
			tween.tween_property(animation,"scale",Vector2(1.0,1.0),time/2)
		false:
			tween.tween_property(animation,"scale",Vector2(1.0-amount,1.0-amount),time/2).set_trans(Tween.TRANS_BOUNCE)
			tween.tween_property(animation,"scale",Vector2(1.0,1.0),time/2)
