extends Control

@onready var guide: Label = $Panel/Guide
@onready var description: Label = $Panel/Description
@onready var texture_rect: TextureRect = $Panel/TextureRect
@onready var confirm: Button = $Panel/Confirm

func _ready():
	GuideManager.guide_ui = self
	confirm.pressed.connect(_on_confirm_pressed)
	hide() # sembunyikan diawal

func show_guide(title: String, desc: String, texture: Texture2D):
	guide.text = title
	description.text = desc
	texture_rect.texture = texture
	show()

func hide_guide():
	hide()

func _on_confirm_pressed():
	Engine.time_scale = 1
	hide_guide()
