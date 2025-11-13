extends Node3D

@export var obstacle_scene: PackedScene
@export var min_spawn_interval := 1.0
@export var max_spawn_interval := 3.0

var timer: Timer

func _ready():
	timer = Timer.new()
	timer.one_shot = true
	timer.timeout.connect(_spawn_obstacle)
	add_child(timer)
	_start_random_timer()


func _spawn_obstacle():
	var obstacle = obstacle_scene.instantiate()
	obstacle.position = Vector3(-7, 1, 0)
	add_child(obstacle)
	
	# setelah spawn, mulai timer baru dengan interval acak
	_start_random_timer()


func _start_random_timer():
	var random_interval = randf_range(min_spawn_interval, max_spawn_interval)
	timer.wait_time = random_interval
	timer.start()
