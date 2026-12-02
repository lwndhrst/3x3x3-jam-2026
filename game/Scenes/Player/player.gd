extends Node2D


signal player_died

@onready var sound: Node = $"../../../Sound"
@onready var animation: Node2D = $Animation
@onready var player_body: AnimatedSprite2D = $Animation/PlayerBody
@onready var slot_hp: TextureProgressBar = $"../SlotHP"


var max_health = 100
var health = 100
var is_alive = true


func update_health(incoming_damage: int, incoming_healing: int = 0) -> void:
	health = mini(health + incoming_healing, max_health)
	health = maxi(health - incoming_damage, 0)
	
	slot_hp.value = health
	
	if health == 0:
		is_alive = false
		emit_signal("player_died")


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	slot_hp.max_value = max_health
	slot_hp.value = health


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	
	pass

func get_attacked(duration:float = 0.2):
	var tween : Tween = create_tween()
	var tween2 : Tween = create_tween()
	resize(0.2,false,0.2)
	tween.tween_property(player_body,"position",Vector2(-10,0),0.1).set_trans(Tween.TRANS_BOUNCE)
	tween.tween_interval(duration)
	tween.tween_property(player_body,"position",Vector2(0,0),0.1).set_trans(Tween.TRANS_BOUNCE)
	tween2.tween_property(player_body,"visible",false,0.08)
	tween2.tween_property(player_body,"visible",true,0.08)
	tween2.tween_property(player_body,"visible",false,0.08)
	tween2.tween_property(player_body,"visible",true,0.08)
	tween2.tween_property(player_body,"visible",false,0.08)
	tween2.tween_property(player_body,"visible",true,0.08)
	sound.play_sound("Defend","Player")


func attack(duration:float = 0.2):
	var tween : Tween = create_tween()
	tween.tween_property(player_body,"position",Vector2(10,0),0.1).set_trans(Tween.TRANS_BOUNCE)
	tween.tween_interval(duration)
	tween.tween_property(player_body,"position",Vector2(0,0),0.1).set_trans(Tween.TRANS_BOUNCE)
	resize(0.2,true,0.2)
	sound.play_sound("Attack","Player")

func resize(time:float = 0.2, up:bool = true, amount: float = 0.1) -> void:
	var tween : Tween = create_tween()
	match up:
		true:
			tween.tween_property(animation,"scale",Vector2(1.0+amount,1.0+amount),time/2)
			tween.tween_property(animation,"scale",Vector2(1.0,1.0),time/2)
		false:
			tween.tween_property(animation,"scale",Vector2(1.0-amount,1.0-amount),time/2)
			tween.tween_property(animation,"scale",Vector2(1.0,1.0),time/2)
	
