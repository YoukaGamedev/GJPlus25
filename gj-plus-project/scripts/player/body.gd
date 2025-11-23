extends Node3D

@onready var animation_player: AnimationPlayer = $"3D Template/AnimationPlayer"

func idle():
	animation_player.speed_scale = 1
	animation_player.play("Idle")

func walk():
	animation_player.speed_scale = 3
	animation_player.play("jalan")

func run():
	animation_player.speed_scale = 2
	animation_player.play("Running")

func climbing():
	animation_player.speed_scale = 3
	animation_player.play("Aiming")
	
func climbingUp():
	animation_player.speed_scale = 1
	animation_player.play("Aiming")
	
func jump():
	animation_player.speed_scale = 2
	animation_player.play("Jumping Animation")
