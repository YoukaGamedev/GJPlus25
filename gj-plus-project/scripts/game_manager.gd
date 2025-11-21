extends Node

# Signals
signal player_died
signal level_completed

# Status game
var is_game_over: bool = false
var is_paused: bool = false
var current_height: float = 0.0

# Referensi
@onready var player = get_tree().get_first_node_in_group("player")

func _ready():
	# Set game manager ke group
	add_to_group("game_manager")

func _process(delta):
	if player and not is_game_over:
		current_height = player.position.y
		update_hud()

func game_over():
	if is_game_over:
		return
	
	is_game_over = true
	player_died.emit()
	print("Game Over!")
	
	# Tunggu 2 detik lalu restart
	await get_tree().create_timer(2.0).timeout
	restart_level()

func level_complete():
	is_game_over = true
	level_completed.emit()
	print("Level Complete!")

func restart_level():
	get_tree().reload_current_scene()

func update_hud():
	# Update UI (akan dibuat nanti)
	pass
