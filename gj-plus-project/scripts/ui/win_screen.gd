extends Control

@onready var retry_button: Button = $Retry
@onready var next_button: Button = $"Next level"
@onready var sound: AudioStreamPlayer = $Sound
@onready var animation_player: AnimationPlayer = $AnimationPlayer

var click := preload("res://assets/audio/casual-click-pop-ui-3-262120.mp3")
var hover := preload("res://assets/audio/hover.mp3")

var pause
var settings

func _ready():
	visible = false
	
	# Connect tombol
	retry_button.pressed.connect(_on_retry_pressed)
	next_button.pressed.connect(_on_next_pressed)
	pause = get_tree().get_first_node_in_group("pause")
	settings = get_tree().get_first_node_in_group("settings")
	# Listen sinyal dari GameManager
	GameManager.level_completed.connect(show_win)

func play_sfx(stream: AudioStream):
	sound.stream = stream
	sound.play()

func show_win():
	visible = true


func _on_retry_pressed():
	GameManager.set_time_scale(1)
	play_sfx(click)
	visible = false
	LoadingManager.change_scene("level_1")
	#pause.queue_free()
	#settings.queue_free()
	queue_free()


func _on_next_pressed():
	var current_scene: String = get_tree().current_scene.scene_file_path

	# Ambil nama level (contoh: level_3)
	var name = current_scene.get_file().get_basename()
	var level_num = int(name.split("_")[-1])
	var next_level = level_num + 1

	# Cuma kirim nama level saja, tanpa folder
	var next_scene_name = "level_" + str(next_level)

	print("Next scene name:", next_scene_name)

	# Cek apakah level tersebut ada di LoadingManager
	if LoadingManager.has_scene(next_scene_name):
		GameManager.set_time_scale(1)
		play_sfx(click)
		#animation_player.play("close")
		#await animation_player.animation_finished
		visible = false
		LoadingManager.change_scene(next_scene_name)
	else:
		# Jika level habis, kembali ke menu
		GameManager.set_time_scale(1)
		play_sfx(click)
		#animation_player.play("close")
		#await animation_player.animation_finished
		visible = false
		LoadingManager.change_scene("main_menu")


func _on_next_level_mouse_entered() -> void:
	play_sfx(hover)


func _on_retry_mouse_entered() -> void:
	play_sfx(hover)
