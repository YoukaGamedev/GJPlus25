extends Node3D

@export var spawn_interval: float = 1.0   # detik antar spawn
@export var x_spawn_offset: float = 0.0  # spawn di depan player
@export var y_spawn: float = 200.0          # tinggi spawn
@export var z_min: float = -400.0           # batas Z min
@export var z_max: float = 400.0            # batas Z max

@export var food_scenes: Array[PackedScene] = []

var timer: float = 0.0
var player: Node3D

func _ready():
	# cari player
	player = get_tree().get_first_node_in_group("player")
	randomize()  # agar spawn acak lebih variatif

func _process(delta):
	timer += delta
	if timer >= spawn_interval:
		spawn_food()
		timer = 0.0

func spawn_food():
	# pilih makanan acak
	var index = randi() % food_scenes.size()
	var food_scene = food_scenes[index]
	var food_instance = food_scene.instantiate()
	
	# posisi spawn acak
	var z_pos = randf_range(z_min, z_max)
	var x_pos = player.position.x + x_spawn_offset
	food_instance.position = Vector3(x_pos, y_spawn, z_pos)
	
	# tambahkan ke scene
	get_parent().add_child(food_instance)
