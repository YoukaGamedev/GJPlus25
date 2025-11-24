extends Node3D

var bgs := preload("res://assets/audio/BGM GAMEPLAY.mp3")

func _ready():
	GameManager.play_bgm(bgs)
	
	GuideManager.register_guide(
		"jump",
		"How to Jump",
		"Press the SPACE key to jump and avoid obstacles.",
		preload("res://assets/guide/jump.png")
	)

	GuideManager.register_guide(
		"hang",
		"Hanging",
		"Approach a climbable ledge to grab onto it. Use A or D and jump to move sideways while hanging. Press Jump to climb up or leap off the ledge.",
		preload("res://assets/guide/hang.png")
	)

	GuideManager.register_guide(
		"eat",
		"Eat Power-Up",
		"Eat the chicken to restore your power. When your power bar is full, you gain a temporary strength boost that makes it easier to overcome obstacles.",
		preload("res://assets/guide/eat.png")
	)
	
	GuideManager.register_guide(
	"water",
	"Rising Water",
	"The water level keeps rising! Move quickly, climb fast, and reach the finish line before the water catches up to you.",
	preload("res://assets/guide/jump.png")
	)

	GuideManager.register_guide(
		"obstacle",
		"Think to Survive",
		"Some obstacles require more than speed. Observe your surroundings, find clues, and use your brain to figure out the correct path to progress.",
		preload("res://assets/guide/obstacle.png")
)
