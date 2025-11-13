extends Node3D

@onready var animation_player: AnimationPlayer = $AnimationPlayer

func idle():
	animation_player.speed_scale = 1
	animation_player.play("Idle")

func walk():
	animation_player.speed_scale = 3
	animation_player.play("Walking")

func run():
	animation_player.speed_scale = 3
	animation_player.play("lari")

func jump():
	animation_player.speed_scale = 1
	animation_player.play("Jumping Animation")

func crawl():
	animation_player.speed_scale = 3
	animation_player.play("manjat")
