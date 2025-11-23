extends Control

@onready var start_button     = $VBoxContainer/StartButton
@onready var settings_button  = $VBoxContainer/SettingsButton
@onready var exit_button      = $VBoxContainer/ExitButton
@onready var menu: VBoxContainer = $VBoxContainer
@onready var credit: Control = $Credit

# Load SettingsScreen
var settings_scene := preload("res://scenes/ui/settings_screen.tscn")
var settings_screen   # instance
var  ui_layer


func _ready():
	start_button.grab_focus()
	Engine.time_scale = 1
	
	credit.visible = false
	
	start_button.pressed.connect(_on_start_pressed)
	settings_button.pressed.connect(_on_settings_pressed)
	exit_button.pressed.connect(_on_exit_pressed)
	
	
	ui_layer = get_tree().get_first_node_in_group("hud")


func _on_start_pressed():
	$Button.play()
	LoadingManager.change_scene("level_1")


func _on_settings_pressed():
	$Button.play()
	if not settings_screen:
		settings_screen = settings_scene.instantiate()
		settings_screen.add_to_group("settings")
		ui_layer.add_child(settings_screen)

	settings_screen.show_settings()


func _on_exit_pressed():
	$Button.play()
	get_tree().quit()


func _on_credit_button_pressed() -> void:
	$Button.play()
	credit.visible = true
