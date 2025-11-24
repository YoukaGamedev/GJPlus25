extends Control

@onready var button: Button = $Button
@onready var sound: AudioStreamPlayer = $Sound
@onready var animation_player: AnimationPlayer = $AnimationPlayer

var click := preload("res://assets/audio/casual-click-pop-ui-3-262120.mp3")
var hover := preload("res://assets/audio/hover.mp3")

func _ready() -> void:
	visible = false

func play_sfx(stream: AudioStream):
	sound.stream = stream
	sound.play()

func credit_screen():
	visible = true
	animation_player.play("open")
	await animation_player.animation_finished

func _on_button_pressed() -> void:
	play_sfx(click)
	animation_player.play("close")
	await animation_player.animation_finished
	visible = false


func _on_button_mouse_entered() -> void:
	play_sfx(hover)
