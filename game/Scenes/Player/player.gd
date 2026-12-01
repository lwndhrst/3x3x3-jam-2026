extends Node2D

@onready var animation: Node2D = $Animation

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	await get_tree().create_timer(1).timeout
	resize(0.2,false,0.3)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	
	pass


func resize(time:float = 0.2, up:bool = true, amount: float = 0.1) -> void:
	var tween : Tween = create_tween()
	match up:
		true:
			tween.tween_property(animation,"scale",Vector2(1.0+amount,1.0+amount),time/2)
			tween.tween_property(animation,"scale",Vector2(1.0,1.0),time/2)
		false:
			tween.tween_property(animation,"scale",Vector2(1.0-amount,1.0-amount),time/2)
			tween.tween_property(animation,"scale",Vector2(1.0,1.0),time/2)
	
