extends Control

@onready var restart_button: Button = $HBoxContainer/Restart
@onready var main_menu_button: Button = $HBoxContainer/MainMenu
@onready var sound: AudioStreamPlayer = $Sound

var loseSound := preload("res://assets/audio/negative_beeps-6008.mp3")

func _ready():
	# Sembunyikan UI saat awal
	visible = true
	Engine.time_scale = 1

	# Sambungkan tombol
	restart_button.pressed.connect(_on_restart_pressed)
	main_menu_button.pressed.connect(_on_main_menu_pressed)

	# Dengarkan sinyal dari GameManager
	GameManager.player_died.connect(show_game_over)

func play_sfx(stream: AudioStream):
	sound.stream = stream
	sound.play()

func show_game_over():
	visible = true    # tampilkan overlay
	play_sfx(loseSound)
	Engine.time_scale = 0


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
