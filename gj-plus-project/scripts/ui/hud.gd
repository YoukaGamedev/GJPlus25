extends Control

@onready var height_label = $HeightLabel
@onready var water_progress = $WaterProgress
@onready var health_bar = $HealthBar
@onready var stamina_bar = $StaminaBar
@onready var level_label: Label = $Level

var player: CharacterBody3D
var water: Area3D
var max_height: float = 400.0  # Tinggi maksimal level

func _ready():
	await get_tree().process_frame
	player = get_tree().get_first_node_in_group("player")
	water = get_tree().get_first_node_in_group("tsunamiWater")
	
	water_progress.max_value = max_height
	water_progress.value = 0

func _process(delta):
	if player:
		# Update tinggi pemain
		var height = max(0, player.position.y)
		height_label.text = "Height: %.1f m" % height
		
		# Update health & stamina bar
		if "health" in player and "max_health" in player:
			health_bar.value = player.health
			health_bar.max_value = player.max_health
		if "stamina" in player and "max_stamina" in player:
			stamina_bar.value = player.stamina
			stamina_bar.max_value = player.max_stamina
	
	# Update level berdasarkan nama scene aktif
	var current_scene = get_tree().current_scene
	if current_scene:
		var scene_name = current_scene.name
		level_label.text = scene_name
	
	if water:
		water_progress.value = max(0, water.position.y + 5)
