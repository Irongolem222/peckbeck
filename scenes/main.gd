extends Node2D
@onready var hud: CanvasLayer = $HUD
@onready var scorelabel: Label = $HUD/Scorepanel/Scorelabel


var score: int = 0
var total_doodytied: int = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_setup_level()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _setup_level() -> void:
	var cages = get_tree().get_nodes_in_group("doodytied")
	total_doodytied = cages.size()
	for cage in cages:
		cage.collected.connect(increase_score)
#--- signal handlers

func on_player_died(body):
	body.die()
	print("player dies")
	
#--- score

func increase_score() -> void:
	score += 1
	scorelabel.text = "SCORE: %s" % score
	
	

func _on_kill_zone_body_shape_entered(_body_rid: RID, body: Node2D, _body_shape_index: int, _local_shape_index: int) -> void:
	if body.has_method("die"):
		body.die()

func _on_button_pressed() -> void:
	get_tree().reload_current_scene()
