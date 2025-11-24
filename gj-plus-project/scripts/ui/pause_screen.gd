extends Control

@onready var resume_btn     = $VBoxContainer/Resume
@onready var restart_btn    = $VBoxContainer/Restart
@onready var settings_btn   = $VBoxContainer/Settings
@onready var mainmenu_btn   = $VBoxContainer/MainMenu
@onready var sound: AudioStreamPlayer = $Sound
@onready var animation_player: AnimationPlayer = $AnimationPlayer

var click := preload("res://assets/audio/casual-click-pop-ui-3-262120.mp3")
var hover := preload("res://assets/audio/hover.mp3")
var optionopen := preload("res://assets/audio/optionopen.mp3")

var settings_screen     # referensi SettingsScreen (dari HUD)
var bgm

func _ready():
	visible = false  # disembunyikan dulu

	# cari settings screen di HUD
	settings_screen = get_tree().get_first_node_in_group("settings")
	bgm = get_tree().get_first_node_in_group("BGM")

	if not settings_screen:
		push_warning("SettingsScreen tidak ditemukan! Pastikan settings_screen punya group='settings'.")

	# connect buttons
	resume_btn.pressed.connect(_on_resume_pressed)
	restart_btn.pressed.connect(_on_restart_pressed)
	settings_btn.pressed.connect(_on_settings_pressed)
	mainmenu_btn.pressed.connect(_on_mainmenu_pressed)

func play_sfx(stream: AudioStream):
	sound.stream = stream
	sound.play()
	

# =====================================
#   Tampilkan Pause Screen
# =====================================
func show_pause(): # pause dunia
	GameManager.set_time_scale(0) 
	visible = true
	play_sfx(optionopen)
	#animation_player.play("open")


# =====================================
#   Resume Game
# =====================================
func _on_resume_pressed():
	GameManager.set_time_scale(1)
	play_sfx(click)
	#animation_player.play("close")
	#await animation_player.animation_finished
	visible = false
	bgm.play()


# =====================================
#   Restart Level
# =====================================
func _on_restart_pressed():
	GameManager.set_time_scale(1)
	play_sfx(click)
	#animation_player.play("close")
	#await animation_player.animation_finished
	visible = false
	LoadingManager.change_scene("level_1")

# =====================================
#   Buka Settings
# =====================================
func _on_settings_pressed():
	if settings_screen:
		settings_screen.show_settings()
		play_sfx(click)
		visible = false    # sembunyikan pause saat settings terbuka
	else:
		push_warning("Settings screen belum di-instantiate!")


# =====================================
#   Kembali ke Main Menu
# =====================================
func _on_mainmenu_pressed():
	GameManager.set_time_scale(1)
	play_sfx(click)
	#animation_player.play("close")
	#await animation_player.animation_finished
	visible = false
	LoadingManager.change_scene("main_menu")


func _on_resume_mouse_entered() -> void:
	play_sfx(hover)


func _on_restart_mouse_entered() -> void:
	play_sfx(hover)


func _on_settings_mouse_entered() -> void:
	play_sfx(hover)


func _on_main_menu_mouse_entered() -> void:
	play_sfx(hover)
