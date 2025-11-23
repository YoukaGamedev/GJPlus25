extends Control

@onready var retry_button: Button = $Retry
@onready var next_button: Button = $"Next level"

func _ready():
	visible = true
	
	# Connect tombol
	retry_button.pressed.connect(_on_retry_pressed)
	next_button.pressed.connect(_on_next_pressed)

	# Listen sinyal dari GameManager
	GameManager.level_completed.connect(show_win)


func show_win():
	visible = true
	get_tree().paused = true  # Pause game saat win


func _on_retry_pressed():
	get_tree().paused = false
	LoadingManager.change_scene("level_1")
	visible = false
	Engine.time_scale = 1


func _on_next_pressed():
	get_tree().paused = false

	# Load level berikutnya
	# (ganti dengan sistem level kamu)
	var current_scene: String = get_tree().current_scene.scene_file_path
	var folder = current_scene.get_base_dir()

	# Contoh sistem level: Level1.tscn → Level2.tscn → Level3.tscn
	# Ambil angka dari nama level
	var name = current_scene.get_file().get_basename() # contoh: "Level1"
	var level_num = int(name.strip_letters())          # "1"
	var next_level = level_num + 1

	var next_path = folder + "/Level" + str(next_level) + ".tscn"

	if ResourceLoader.exists(next_path):
		get_tree().change_scene_to_file(next_path)
	else:
		print("Level berikutnya tidak ditemukan:", next_path)
