extends AnimatedSprite2D

@export var fall_speed := 550.0
@export var ground_y := 1200.0

var falling := false

func _ready():
	stop()
	await get_tree().create_timer(1).timeout
	play("fallll")
	falling = true

func _process(delta):
	if falling:
		position.y += fall_speed * delta
		if position.y >= ground_y:
			position.y = ground_y
			falling = false
			stop()
