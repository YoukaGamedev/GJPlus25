extends Control

# Path ke scene game utama
@export var game_scene_path: String = "res://scenes/gameplay/main_game.tscn"
# Path ke scene settings (jika ada)
@export var settings_scene_path: String = "res://scenes/Settings.tscn"

func _ready() -> void:
	# Pastikan tombol terhubung ke fungsi
	$VBoxContainer/Start.pressed.connect(_on_start_pressed)
	$VBoxContainer/Settings.pressed.connect(_on_settings_pressed)
	$VBoxContainer/Exit.pressed.connect(_on_exit_pressed)

func _on_start_pressed() -> void:
	if game_scene_path != "":
		get_tree().change_scene_to_file(game_scene_path)
	else:
		print("⚠️ Path scene game belum diatur.")

func _on_settings_pressed() -> void:
	if settings_scene_path != "":
		get_tree().change_scene_to_file(settings_scene_path)
	else:
		print("⚠️ Path scene settings belum diatur.")

func _on_exit_pressed() -> void:
	get_tree().quit()
