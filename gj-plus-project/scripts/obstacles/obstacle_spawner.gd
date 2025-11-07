extends Node3D

@export var obstacle_scene: PackedScene
@export var spawn_interval = 2.0

func _ready():
	var timer = Timer.new()
	timer.wait_time = spawn_interval
	timer.timeout.connect(_spawn_obstacle)
	add_child(timer)
	timer.start()

func _spawn_obstacle():
	var obstacle = obstacle_scene.instantiate()
	obstacle.position = Vector3(randf_range(-5, 5), 1, 20)
	add_child(obstacle)
