extends Control

@onready var texture_rect_2: TextureRect = $TextureRect2
@onready var animation_player: AnimationPlayer = $AnimationPlayer

func _ready():
	visible = false

func show_warning():
	visible = true
	animation_player.play("warning_flash") # animasi berkedip

func hide_warning():
	animation_player.stop()
	visible = false
