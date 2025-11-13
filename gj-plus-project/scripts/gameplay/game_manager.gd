extends Node

signal level_changed(level: int)

var current_level := 1

func _ready():
	emit_signal("level_changed", current_level)  # kirim level saat awal

func player_crashed():
	print("Player Crashed!")
	get_tree().reload_current_scene()

func level_complete():
	print("Level Complete!")
	current_level += 1
	emit_signal("level_changed", current_level)  # kirim sinyal ke HUD
	get_tree().reload_current_scene()
