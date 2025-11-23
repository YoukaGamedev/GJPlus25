extends Node3D

@export var debris_scene: PackedScene
@export var spawn_interval: float = 1.0
@export var spawn_range_z: float = 800.0

var timer: float = 0.0

func _process(delta):
	timer += delta
	
	if timer >= spawn_interval:
		spawn_debris()
		timer = 0.0

func spawn_debris():
	if not debris_scene:
		return
	
	var debris = debris_scene.instantiate()
	add_child(debris)
	
	# Random X position
	var random_z = randf_range(-spawn_range_z, spawn_range_z)
	debris.position = Vector3(0, 200, random_z)
