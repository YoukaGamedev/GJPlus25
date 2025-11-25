extends Node

signal player_died
signal level_completed

@onready var player: CharacterBody3D = get_tree().get_first_node_in_group("player")
@onready var sound: AudioStreamPlayer = $Sound
@onready var bgm: AudioStreamPlayer = $BGM

var game_over_scene := preload("res://scenes/ui/game_over_screen.tscn")
var win_scene := preload("res://scenes/ui/win_screen.tscn")
var pause_scene := preload("res://scenes/ui/pause_screen.tscn")
var settings_screen = preload("res://scenes/ui/settings_screen.tscn").instantiate()
var hud = preload("res://scenes/ui/hud.tscn").instantiate()
var loseSound := preload("res://assets/audio/negative_beeps-6008.mp3")
var winSound := preload("res://assets/audio/success-fanfare-trumpets-6185.mp3")

var ui_layer
var pause_screen_instance
var is_game_over: bool = false


func _ready():
	set_time_scale(1)
	add_to_group("game_manager")
	add_child(hud)
	ui_layer = get_tree().get_first_node_in_group("hud")
	if not ui_layer:
		push_warning("UI Layer belum dibuat! Buat CanvasLayer dengan group 'hud'.")
	
	# Pause Screen

# GameManager.gd (autoload)
func set_time_scale(value: float):
	Engine.time_scale = value


func play_sfx(stream: AudioStream):
	sound.stream = stream
	sound.play()

func play_bgm(stream: AudioStream):
	bgm.stream = stream
	bgm.stream.loop = true   # aktifkan loop
	bgm.play()

func _process(delta):
	if Input.is_action_just_pressed("Pause") and not is_game_over:
		if not pause_screen_instance:
			pause_screen_instance = pause_scene.instantiate()
			ui_layer.add_child(pause_screen_instance)
			ui_layer.add_child(settings_screen)
			print("Pause Screen sudah dibuat di HUD")
		
		if pause_screen_instance:
			pause_screen_instance.show_pause()
			bgm.stop()

# ======================================================
#                  GAME OVER
# ======================================================
func game_over():
	is_game_over = true
	print("Game Over!")
	player_died.emit()

	_show_game_over()


func _show_game_over():
	set_time_scale(1)
	var screen = game_over_scene.instantiate()
	ui_layer.add_child(screen)
	screen.show_game_over()
	bgm.stop()
	await get_tree().create_timer(1)
	play_sfx(loseSound)
	print("Game Over UI ditampilkan")


# ======================================================
#                 LEVEL COMPLETE
# ======================================================
func level_complete():
	is_game_over = true
	print("Level Complete!")
	level_completed.emit()

	_show_win()


func _show_win():
	set_time_scale(0)
	var screen = win_scene.instantiate()
	ui_layer.add_child(screen)
	screen.show_win()
	bgm.stop()
	await get_tree().create_timer(1)
	play_sfx(winSound)
	print("Win UI ditampilkan")


# ======================================================
#                 UPDATE HUD
# ======================================================
func update_hud():
	pass
