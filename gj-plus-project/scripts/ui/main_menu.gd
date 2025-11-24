extends Control

@onready var start_button     = $VBoxContainer/StartButton
@onready var settings_button  = $VBoxContainer/SettingsButton
@onready var exit_button      = $VBoxContainer/ExitButton
@onready var menu: VBoxContainer = $VBoxContainer
@onready var button: AudioStreamPlayer = $Button

var settings_screen   # instance
var creditScene
var  ui_layer

# Load SettingsScreen
var settings_scene := preload("res://scenes/ui/settings_screen.tscn")
var credit := preload("res://scenes/ui/credit.tscn")
var click := preload("res://assets/audio/casual-click-pop-ui-3-262120.mp3")
var hover := preload("res://assets/audio/hover.mp3")



func _ready():
	start_button.pressed.connect(_on_start_pressed)
	settings_button.pressed.connect(_on_settings_pressed)
	exit_button.pressed.connect(_on_exit_pressed)
	
	
	ui_layer = get_tree().get_first_node_in_group("hud")

func play_sfx(stream: AudioStream):
	button.stream = stream
	button.play()

func _on_start_pressed():
	play_sfx(click)
	LoadingManager.change_scene("level_1")


func _on_settings_pressed():
	play_sfx(click)
	if not settings_screen:
		settings_screen = settings_scene.instantiate()
		settings_screen.add_to_group("settings")
		ui_layer.add_child(settings_screen)

	settings_screen.show_settings()


func _on_exit_pressed():
	play_sfx(click)
	get_tree().quit()


func _on_credit_button_pressed() -> void:
	play_sfx(click)
	if not creditScene:
		creditScene = credit.instantiate()
		creditScene.add_to_group("credit")
		ui_layer.add_child(creditScene)
		
	creditScene.credit_screen()


func _on_start_button_mouse_entered() -> void:
	play_sfx(hover)
	$VBoxContainer/StartButton/TextureRect.visible = true


func _on_settings_button_mouse_entered() -> void:
	play_sfx(hover)
	$VBoxContainer/SettingsButton/TextureRect.visible = true


func _on_credit_button_mouse_entered() -> void:
	play_sfx(hover)
	$VBoxContainer/CreditButton/TextureRect.visible = true

func _on_exit_button_mouse_entered() -> void:
	play_sfx(hover)
	$VBoxContainer/ExitButton/TextureRect.visible = true


func _on_start_button_mouse_exited() -> void:
	$VBoxContainer/StartButton/TextureRect.visible = false


func _on_settings_button_mouse_exited() -> void:
	$VBoxContainer/SettingsButton/TextureRect.visible = false


func _on_credit_button_mouse_exited() -> void:
	$VBoxContainer/CreditButton/TextureRect.visible = false


func _on_exit_button_mouse_exited() -> void:
	$VBoxContainer/ExitButton/TextureRect.visible = false
