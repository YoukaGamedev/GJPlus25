extends Node2D

func _ready():
	$AnimationPlayer.play("fade in")
	await get_tree().create_timer(6). timeout
	$AnimationPlayer.play("fade out")
	await get_tree().create_timer(6). timeout
	LoadingManager.change_scene("main_menu")
