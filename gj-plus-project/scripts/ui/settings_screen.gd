extends Control

# Referensi node UI
@onready var master_slider: HSlider      = $Panel/VBoxContainer/Master/MasterSlider
@onready var music_slider: HSlider       = $Panel/VBoxContainer/Music/MusicSlider
@onready var sfx_slider: HSlider         = $Panel/VBoxContainer/SFX/SfxSlider
@onready var fullscreen_toggle: CheckBox = $Panel/VBoxContainer/FullScreen/FullscreenToggle
@onready var graphics_option: OptionButton = $Panel/VBoxContainer/Graphics/GraphicsOption
@onready var back_button: Button         = $Panel/VBoxContainer/BackButton
@onready var sound: AudioStreamPlayer = $Sound
@onready var animation_player: AnimationPlayer = $AnimationPlayer

var click := preload("res://assets/audio/casual-click-pop-ui-3-262120.mp3")
var hover := preload("res://assets/audio/hover.mp3")
var optionopen := preload("res://assets/audio/optionopen.mp3")
var bgm


func _ready():
	visible = false   # disembunyikan dulu

	# Isi pilihan grafik
	graphics_option.clear()
	graphics_option.add_item("Low")
	graphics_option.add_item("Medium")
	graphics_option.add_item("High")
	graphics_option.add_item("Ultra")

	# Load settings jika ada
	_load_settings()

	# Connect signals
	master_slider.value_changed.connect(_on_master_volume_changed)
	music_slider.value_changed.connect(_on_music_volume_changed)
	sfx_slider.value_changed.connect(_on_sfx_volume_changed)
	fullscreen_toggle.toggled.connect(_on_fullscreen_toggle)
	graphics_option.item_selected.connect(_on_graphics_selected)
	back_button.pressed.connect(_on_back_pressed)


func play_sfx(stream: AudioStream):
	sound.stream = stream
	sound.play()

# ============= SHOW & HIDE ==================
func show_settings():
	GameManager.set_time_scale(0)  # pause
	visible = true


func hide_settings():
	GameManager.set_time_scale(1)
	play_sfx(click)
	#animation_player.play("close")
	#await animation_player.animation_finished
	visible = false
	_save_settings()

# Helper: ubah nilai slider 0 → 1 menjadi dB aman: -60 dB → -6 dB
func safe_linear_to_db(value: float) -> float:
	var min_db := -60.0  # mute
	var max_db := -6.0   # volume aman, tidak terlalu keras
	return lerp(min_db, max_db, clamp(value, 0.0, 1.0))

# ============= FUNGSI VOLUME ==================
func _on_master_volume_changed(value):
	AudioServer.set_bus_volume_db(AudioServer.get_bus_index("Master"), safe_linear_to_db(value))

func _on_music_volume_changed(value):
	AudioServer.set_bus_volume_db(AudioServer.get_bus_index("Music"), safe_linear_to_db(value))

func _on_sfx_volume_changed(value):
	AudioServer.set_bus_volume_db(AudioServer.get_bus_index("SFX"), safe_linear_to_db(value))



# ============= FULLSCREEN ======================
func _on_fullscreen_toggle(pressed):
	play_sfx(click)
	DisplayServer.window_set_mode(
		DisplayServer.WINDOW_MODE_FULLSCREEN if pressed
		else DisplayServer.WINDOW_MODE_WINDOWED
	)


# ============= GRAFIK ==========================
func _on_graphics_selected(index):
	match index:
		0: ProjectSettings.set_setting("rendering/quality/filters/msaa", 0)
		1: ProjectSettings.set_setting("rendering/quality/filters/msaa", 2)
		2: ProjectSettings.set_setting("rendering/quality/filters/msaa", 4)
		3: ProjectSettings.set_setting("rendering/quality/filters/msaa", 8)
	print("Graphics set to level:", index)


# ============= BUTTON BACK ======================
func _on_back_pressed():
	hide_settings()


# ============= SAVE & LOAD SETTINGS =============
func _save_settings():
	var save_data = {
		"master": master_slider.value,
		"music": music_slider.value,
		"sfx": sfx_slider.value,
		"fullscreen": fullscreen_toggle.button_pressed,
		"graphics": graphics_option.selected
	}

	var file = FileAccess.open("user://settings.save", FileAccess.WRITE)
	file.store_var(save_data)
	file.close()


func _load_settings():
	if not FileAccess.file_exists("user://settings.save"):
		return

	var file = FileAccess.open("user://settings.save", FileAccess.READ)
	var data = file.get_var()
	file.close()

	master_slider.value = data.get("master", 1.0)
	music_slider.value = data.get("music", 1.0)
	sfx_slider.value = data.get("sfx", 1.0)
	fullscreen_toggle.button_pressed = data.get("fullscreen", false)
	graphics_option.select(data.get("graphics", 1))


func _on_back_button_mouse_entered() -> void:
	play_sfx(hover)
