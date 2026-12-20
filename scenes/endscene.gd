extends Control

@export var frames: Array[Texture2D] = []
@export var seconds_per_frame: float = 0.15

@onready var texture_rect: TextureRect = $TextureRect
@onready var play_again: Button = $playagain

func _ready() -> void:
	play_again.pressed.connect(_on_playagain_pressed)
	play_again.hide()
	for frame in frames:
		texture_rect.texture = frame
		await get_tree().create_timer(seconds_per_frame).timeout
	play_again.show()

func _on_playagain_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main.tscn")
