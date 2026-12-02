extends Node2D

@onready var animation: Node2D = $Animation
@onready var player_body: AnimatedSprite2D = $Animation/PlayerBody

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	
	pass

func get_attacked(duration:float = 0.2):
	var tween : Tween = create_tween()
	resize(0.2,false,0.2)
	tween.tween_property(player_body,"position",Vector2(10,0),0.1).set_trans(Tween.TRANS_BOUNCE)
	tween.tween_interval(duration)
	tween.tween_property(player_body,"position",Vector2(0,0),0.1).set_trans(Tween.TRANS_BOUNCE)
	

func attack(duration:float = 0.2):
	var tween : Tween = create_tween()
	tween.tween_property(player_body,"position",Vector2(-10,0),0.1).set_trans(Tween.TRANS_BOUNCE)
	tween.tween_interval(duration)
	tween.tween_property(player_body,"position",Vector2(0,0),0.1).set_trans(Tween.TRANS_BOUNCE)
	resize(0.2,true,0.2)

func resize(time:float = 0.2, up:bool = true, amount: float = 0.1) -> void:
	var tween : Tween = create_tween()
	match up:
		true:
			tween.tween_property(animation,"scale",Vector2(1.0+amount,1.0+amount),time/2)
			tween.tween_property(animation,"scale",Vector2(1.0,1.0),time/2)
		false:
			tween.tween_property(animation,"scale",Vector2(1.0-amount,1.0-amount),time/2)
			tween.tween_property(animation,"scale",Vector2(1.0,1.0),time/2)
	
