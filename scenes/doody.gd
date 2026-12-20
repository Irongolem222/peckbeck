extends CharacterBody2D

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var doody_shape: CollisionShape2D = $doodyshape
@onready var blob_shape: CollisionShape2D = $blobshape
@onready var head_check: RayCast2D = $Headcheck

const SPEED = 300.0
const BLOB_SPEED = 180.0
const JUMP_VELOCITY = -850.0
var alive = true
var is_blob := false

func _ready() -> void:
	add_to_group("player")

func _physics_process(delta: float) -> void:
	if !alive:
		return

	# animation
	if is_blob:
		animated_sprite_2d.animation = "blob"
	elif velocity.x > 1 or velocity.x < -1:
		animated_sprite_2d.animation = "run"
	else:
		animated_sprite_2d.animation = "idle"

	# gravity
	if not is_on_floor():
		velocity += get_gravity() * delta
		if not is_blob:
			animated_sprite_2d.animation = "jump"

	# jump (doody only)
	if Input.is_action_just_pressed("jump") :
		velocity.y = JUMP_VELOCITY

	# movement
	var current_speed = BLOB_SPEED if is_blob else SPEED
	var direction := Input.get_axis("left", "right")
	if direction:
		velocity.x = direction * current_speed
	else:
		velocity.x = move_toward(velocity.x, 0, current_speed)

	move_and_slide()

	# r = regenerate
	if Input.is_action_just_pressed("regenerate") and is_blob and not head_check.is_colliding():
		become_doody()

	if direction == 1.0:
		animated_sprite_2d.flip_h = false
	elif direction == -1.0:
		animated_sprite_2d.flip_h = true

func become_blob() -> void:
	if is_blob:
		return
	is_blob = true
	doody_shape.set_deferred("disabled", true)
	blob_shape.set_deferred("disabled", false)

func become_doody() -> void:
	if not is_blob:
		return
	is_blob = false
	blob_shape.set_deferred("disabled", true)
	doody_shape.set_deferred("disabled", false)

func die() -> void:
	if not alive:
		return
	alive = false
	velocity = Vector2.ZERO
	get_tree().reload_current_scene.call_deferred()
