extends Area2D

@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D

signal collected

func _ready() -> void:
	add_to_group("doodytied")
	if not body_entered.is_connected(_on_body_entered):
		body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node2D) -> void:
	if not body.is_in_group("player"):
		return
	collected.emit()
	collision_shape_2d.set_deferred("disabled", true)
	var tween := create_tween()
	tween.tween_property(self, "modulate:a", 0.0, 0.3)
	await tween.finished
	queue_free()
