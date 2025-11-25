extends Control

@onready var restart_button: Button = $HBoxContainer/Restart
@onready var main_menu_button: Button = $HBoxContainer/MainMenu
@onready var sound: AudioStreamPlayer = $Sound
@onready var animation_player: AnimationPlayer = $AnimationPlayer

var click := preload("res://assets/audio/casual-click-pop-ui-3-262120.mp3")
var hover := preload("res://assets/audio/hover.mp3")
var pause
var settings

func _ready():
	visible = false

	# Sambungkan tombol
	restart_button.pressed.connect(_on_restart_pressed)
	main_menu_button.pressed.connect(_on_main_menu_pressed)
	
	pause = get_tree().get_first_node_in_group("pause")
	settings = get_tree().get_first_node_in_group("settings")
	
	# Dengarkan sinyal dari GameManager
	GameManager.player_died.connect(show_game_over)

func play_sfx(stream: AudioStream):
	sound.stream = stream
	sound.play()

func show_game_over():
	visible = true    # tampilkan overlay


func _on_restart_pressed():
	GameManager.set_time_scale(1)
	play_sfx(click)
	visible = false
	LoadingManager.change_scene("level_1")
	#pause.queue_free()
	#settings.queue_free()
	queue_free()


func _on_main_menu_pressed() -> void:
	GameManager.set_time_scale(1)
	play_sfx(click)
	visible = false
	LoadingManager.change_scene("main_menu")
	#pause.queue_free()
	#settings.queue_free()
	queue_free()


func _on_restart_mouse_entered() -> void:
	play_sfx(hover)


func _on_main_menu_mouse_entered() -> void:
	play_sfx(hover)
