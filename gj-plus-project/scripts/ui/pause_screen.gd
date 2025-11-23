extends Control

@onready var resume_btn     = $VBoxContainer/Resume
@onready var restart_btn    = $VBoxContainer/Restart
@onready var settings_btn   = $VBoxContainer/Settings
@onready var mainmenu_btn   = $VBoxContainer/MainMenu

var settings_screen     # referensi SettingsScreen (dari HUD)

func _ready():
	Engine.time_scale = 1
	visible = false  # disembunyikan dulu

	# cari settings screen di HUD
	settings_screen = get_tree().get_first_node_in_group("settings")

	if not settings_screen:
		push_warning("SettingsScreen tidak ditemukan! Pastikan settings_screen punya group='settings'.")

	# connect buttons
	resume_btn.pressed.connect(_on_resume_pressed)
	restart_btn.pressed.connect(_on_restart_pressed)
	settings_btn.pressed.connect(_on_settings_pressed)
	mainmenu_btn.pressed.connect(_on_mainmenu_pressed)


# =====================================
#   Tampilkan Pause Screen
# =====================================
func show_pause():
	visible = true
	Engine.time_scale = 0   # pause dunia


# =====================================
#   Resume Game
# =====================================
func _on_resume_pressed():
	Engine.time_scale = 1
	visible = false


# =====================================
#   Restart Level
# =====================================
func _on_restart_pressed():
	Engine.time_scale = 1
	#await get_tree().process_frame
	visible = false
	LoadingManager.change_scene("level_1")

# =====================================
#   Buka Settings
# =====================================
func _on_settings_pressed():
	if settings_screen:
		settings_screen.show_settings()
		Engine.time_scale = 0
		visible = false    # sembunyikan pause saat settings terbuka
	else:
		push_warning("Settings screen belum di-instantiate!")


# =====================================
#   Kembali ke Main Menu
# =====================================
func _on_mainmenu_pressed():
	Engine.time_scale = 1
	#await get_tree().process_frame
	visible = false
	LoadingManager.change_scene("main_menu")
