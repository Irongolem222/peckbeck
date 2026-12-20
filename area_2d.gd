extends Area2D
@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D
@onready var sprite_2d: Sprite2D = $Sprite2D


signal collected 




func _on_body_entered(body: Node2D) -> void:
	sprite_2d.play ("collected")
	collected.emit()
	collision_shape_2d.set_deferred("disabled", true)
	
	


func _on_animated_sprite_2d_animation_looped() -> void:
	if sprite_2d.animation == "collected":
		queue_free()
