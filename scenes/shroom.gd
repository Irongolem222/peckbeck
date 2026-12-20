extends Area2D



func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player") and body.is_blob:
		body.become_doody()
		queue_free()
