extends Node3D

func _ready():
	Engine.time_scale = 1
	
	GuideManager.register_guide(
		"jump",
		"How to Jump",
		"Press the SPACE key to jump and avoid obstacles.",
		preload("res://assets/guide/Over Field 2025-11-10 11-54-37 Origin.png")
	)

	GuideManager.register_guide(
		"move",
		"Basic Movement",
		"Use A and D to move left and right. Keep moving to outrun the rising water.",
		preload("res://assets/guide/Over Field 2025-11-10 11-54-37 Origin.png")
	)
