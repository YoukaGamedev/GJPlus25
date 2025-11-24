extends Control

@onready var guide: Label = $Panel/Guide
@onready var description: Label = $Panel/Description
@onready var texture_rect: TextureRect = $Panel/TextureRect
@onready var confirm: Button = $Panel/Confirm
@onready var sound: AudioStreamPlayer = $Sound
@onready var animation_player: AnimationPlayer = $AnimationPlayer

var click := preload("res://assets/audio/casual-click-pop-ui-3-262120.mp3")
var open := preload("res://assets/audio/book-opening-345808.mp3")
var hover := preload("res://assets/audio/hover.mp3")


func _ready():
	GuideManager.guide_ui = self
	confirm.pressed.connect(_on_confirm_pressed)
	hide()
	

func play_sfx(stream: AudioStream):
	sound.stream = stream
	sound.play()
	

func _on_confirm_pressed():
	GameManager.set_time_scale(1)
	play_sfx(click)
	#animation_player.play("close")
	#await animation_player.animation_finished
	hide()

func show_guide(title: String, desc: String, texture: Texture2D):
	GameManager.set_time_scale(0)
	play_sfx(open)
	guide.text = title
	description.text = desc
	texture_rect.texture = texture
	show()

func _on_confirm_mouse_entered() -> void:
	play_sfx(hover)
