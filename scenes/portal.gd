extends Area2D

@onready var hint: Label = $HintLabel
var done := false

func _ready() -> void:
	hint.hide()
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node2D) -> void:
	if done or not body.is_in_group("player"):
		return
	var main = get_tree().current_scene
	if main.score >= main.total_doodytied:
		done = true
		get_tree().change_scene_to_file.call_deferred("res://scenes/endscene.tscn")
	else:
		hint.show()
		await get_tree().create_timer(2.0).timeout
		hint.hide()
