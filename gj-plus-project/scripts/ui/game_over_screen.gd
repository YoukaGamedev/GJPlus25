extends Control

@onready var restart_button: Button = $HBoxContainer/Restart
@onready var main_menu_button: Button = $HBoxContainer/MainMenu

func _ready():
	# Sembunyikan UI saat awal
	visible = true

	# Sambungkan tombol
	restart_button.pressed.connect(_on_restart_pressed)
	main_menu_button.pressed.connect(_on_main_menu_pressed)

	# Dengarkan sinyal dari GameManager
	GameManager.player_died.connect(show_game_over)


func show_game_over():
	visible = true    # tampilkan overlay
	get_tree().paused = true   # pause game agar tidak bergerak


func _on_restart_pressed():
	get_tree().paused = false
	Engine.time_scale = 1
	visible = false
	LoadingManager.change_scene("level_1")


func _on_main_menu_pressed() -> void:
	get_tree().paused = false
	Engine.time_scale = 1
	visible = false
	LoadingManager.change_scene("main_menu")
