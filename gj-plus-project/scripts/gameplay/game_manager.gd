extends Node

var current_level = 1

func player_crashed():
	print("Player Crashed!")
	# Tampilkan UI Game Over
	get_tree().reload_current_scene()

func level_complete():
	print("Level Complete!")
	current_level += 1
	# Load level berikutnya atau tampilkan UI Win
