extends Control

@onready var button: Button = $Button

func _ready() -> void:
	visible = false

func show_settings():
	visible = true

func _on_button_pressed() -> void:
	visible = false
