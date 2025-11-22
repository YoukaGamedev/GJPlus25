extends StaticBody3D

@export var fall_delay: float = 2.0          # delay sebelum runtuh
@export var fall_distance: float = 5.0       # jarak turun gedung
@export var fall_rotation: Vector3 = Vector3(-90, 0, 0) # rotasi runtuh
@export var fall_time: float = 1.0           # durasi animasi

@onready var area_3d: Area3D = $Area3D

var has_fallen: bool = false
var start_transform: Transform3D

func _ready():
	start_transform = global_transform
	
	if area_3d:
		area_3d.body_entered.connect(_on_trigger_body_entered)
	else:
		push_warning("Area3D trigger tidak ditemukan!")

func _on_trigger_body_entered(body: Node) -> void:
	if has_fallen:
		return
	if body.is_in_group("player"):
		has_fallen = true
		_trigger_fall()

func _trigger_fall() -> void:
	# tunggu delay sebelum runtuh
	await get_tree().create_timer(fall_delay).timeout
	
	# pastikan node masih valid
	if not is_instance_valid(self):
		return
	
	await _animate_fall()

func _animate_fall() -> void:
	var timer: float = 0.0
	var initial_transform = global_transform
	
	# hitung target transform: rotasi + turun
	var rot = Basis().rotated(Vector3(1,0,0), deg_to_rad(fall_rotation.x))
	rot = rot.rotated(Vector3(0,1,0), deg_to_rad(fall_rotation.y))
	rot = rot.rotated(Vector3(0,0,1), deg_to_rad(fall_rotation.z))
	
	var target_transform = Transform3D(rot, start_transform.origin + Vector3(0, -fall_distance, 0))
	
	while timer < fall_time:
		timer += get_process_delta_time()
		var t = clamp(timer / fall_time, 0, 1)
		global_transform.origin = initial_transform.origin.lerp(target_transform.origin, t)
		global_transform.basis = initial_transform.basis.slerp(target_transform.basis, t)
		#await get_tree().process_frame
	
	print("Gedung runtuh!")
