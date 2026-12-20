extends Node2D
@onready var score_label: Label = $"HUD/score panel/ScoreLabel"
@onready var game_over: CanvasLayer = $GameOver



var score: int = 0
var total_shards: int = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_setup_level()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _setup_level() -> void:
	
	#connect shards 
		#connect shards
	var shards = $levelroot.get_node_or_null("shards")
	if shards:
		total_shards = shards.get_child_count() 
		for enemy in shards.get_children():
			enemy.collected.connect(increase_score)
	
	#connect enemies
	var enemies = $levelroot.get_node_or_null("enemies")
	if enemies:
		for enemy in enemies.get_children():
			enemy.player_died.connect(on_player_died)
			

#--- signal handlers

func on_player_died(body):
	body.die()
	print("player dies")
	
#--- score

func increase_score() -> void:
	score += 1
	score_label.text = "SCORE: %s" % score
	if score >= total_shards:
		await get_tree().create_timer(1.0).timeout
		get_tree().change_scene_to_file("res://scenes/cut_scene.tscn")
	
func show_game_over() -> void:
	game_over.show() 
	

	

	

func _on_kill_zone_body_shape_entered(_body_rid: RID, body: Node2D, _body_shape_index: int, _local_shape_index: int) -> void:
	if body.has_method("die"):
		body.die()

func _on_button_pressed() -> void:
	get_tree().reload_current_scene()
