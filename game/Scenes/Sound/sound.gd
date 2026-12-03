extends Node

@onready var music_stream: AudioStreamPlayer = $MusicStream
@onready var ui_stream: AudioStreamPlayer = $UIStream
@onready var player_stream: AudioStreamPlayer2D = $PlayerStream
@onready var enemy_stream_1: AudioStreamPlayer2D = $EnemyStream1
@onready var enemy_stream_2: AudioStreamPlayer2D = $EnemyStream2
@onready var enemy_stream_3: AudioStreamPlayer2D = $EnemyStream3

func _ready() -> void:
	music_stream.play()
	pass

var sound_dict : Dictionary = {
	"UI_hover":"uid://by1bi5wpjgfig",
	"UI_press":"uid://ctod0eqlb84w1",
	"Attack":"uid://dnpxk85k4d7m8",
	"Defend":"uid://c7if4o56b2nxs",
	"Death":"uid://dgxyo6v25tejn",
	"UI_item_fail":"uid://b73yxd16jjene",
	"UI_item_succeed":"uid://by1bi5wpjgfig",
	"UI_item_pickup":"uid://ctod0eqlb84w1",
}


func play_sound(sound:String,who:String = "None"):
	if sound_dict.get(sound) != null:
		match who:
			"None":
				ui_stream.stream = load(sound_dict.get(sound))
				ui_stream.play()
			"Player":
				player_stream.stream = load(sound_dict.get(sound))
				player_stream.play()
			"Enemy1":
				enemy_stream_1.stream = load(sound_dict.get(sound))
				enemy_stream_1.play()
			"Enemy2":
				enemy_stream_2.stream = load(sound_dict.get(sound))
				enemy_stream_2.play()
			"Enemy3":
				enemy_stream_3.stream = load(sound_dict.get(sound))
				enemy_stream_3.play()
