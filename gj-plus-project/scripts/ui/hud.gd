extends CanvasLayer

@onready var height_label = $HUDContainer/HeightLabel
@onready var water_progress = $HUDContainer/WaterProgress

var player: CharacterBody3D
var water: Area3D
var max_height: float = 50.0  # Tinggi maksimal level

func _ready():
	# Cari referensi
	await get_tree().process_frame
	player = get_tree().get_first_node_in_group("player")
	water = get_tree().get_first_node_in_group("tsunamiWater")
	
	# Setup progress bar
	water_progress.max_value = max_height
	water_progress.value = 0

func _process(delta):
	if player:
		var height = max(0, player.position.y)
		height_label.text = "Height: %.1f m" % height
	
	if water:
		water_progress.value = water.position.y + 5  # +5 karena start di -5
