extends CharacterBody3D

# Konstanta Movement
const SPEED = 5.0
const JUMP_VELOCITY = 10.0
const GRAVITY = 20.0

# Referensi
@onready var mesh = $MeshInstance3D

func _ready():
	# Setup awal jika perlu
	pass

func _physics_process(delta):
	# Gravitasi
	if not is_on_floor():
		velocity.y -= GRAVITY * delta
	
	# Lompat
	if Input.is_action_just_pressed("Lompat") and is_on_floor():
		velocity.y = JUMP_VELOCITY
	
	# Input horizontal
	var input_dir = Input.get_axis("Kiri", "Kanan")
	
	# Movement (hanya X axis untuk side-scrolling)
	if input_dir != 0:
		velocity.z = input_dir * SPEED
	else:
		velocity.z = move_toward(velocity.z, 0, SPEED)
	
	# Pindahkan karakter
	move_and_slide()
	
	# Flip sprite sesuai arah (opsional)
	if input_dir > 0:
		mesh.scale.z = abs(mesh.scale.z)
	elif input_dir < 0:
		mesh.scale.z = -abs(mesh.scale.z)
