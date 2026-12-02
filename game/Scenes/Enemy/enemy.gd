extends Node2D

@onready var animation: Node2D = $Animation
@onready var enemy_body: AnimatedSprite2D = $Animation/EnemyBody

var enemy_types : Dictionary = {
	"Baylic":"uid://cihuid37tre3p",
	"Latyn":"uid://dldiihm5oe8pt",
	"Syin":"uid://ceghrj0hqm3at",
	"Seraciel":"uid://dr3rigad5k4ia",
	"Lesky":"uid://cqa8rotmcxpc0",
	"Sculby":"uid://budqvk2nvijuf",
	"Strubek":"uid://d0vvtua5oo0ek",
	"Skuber the Twins":"uid://cb4jy7hukoc1s",
}
var all_enemies : Array = ["Baylic", "Latyn", "Syin", "Syin", "Seraciel", "Lesky", "Sculby", "Strubek", "Skuber the Twins"]
var skelly_enemies : Array = ["Lesky", "Sculby", "Strubek", "Skuber the Twins"]
var angel_enemies : Array = ["Baylic", "Latyn", "Syin", "Syin", "Seraciel"]
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	await get_tree().create_timer(1).timeout
	resize(0.2,false,0.3)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("ui_accept"):
		change_enemy_to(all_enemies.pick_random())

func change_enemy_to(enemy_name:String):
	enemy_body.sprite_frames = load(enemy_types.get(enemy_name))
	if not enemy_body.is_playing():
		enemy_body.play()


func resize(time:float = 0.2, up:bool = true, amount: float = 0.1) -> void:
	var tween : Tween = create_tween()
	match up:
		true:
			tween.tween_property(animation,"scale",Vector2(1.0+amount,1.0+amount),time/2)
			tween.tween_property(animation,"scale",Vector2(1.0,1.0),time/2)
		false:
			tween.tween_property(animation,"scale",Vector2(1.0-amount,1.0-amount),time/2)
			tween.tween_property(animation,"scale",Vector2(1.0,1.0),time/2)
