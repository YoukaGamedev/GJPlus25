extends CharacterBody3D

signal player_died

# --- Movement Constants ---
const SPEED = 5.0
const JUMP_VELOCITY = 10.0
const GRAVITY = 20.0
const STAMINA_DRAIN_RATE = 5.0      # per detik saat bergerak

# --- Health & Stamina ---
@export var max_health: float = 100
@export var max_stamina: float = 100

var health: float
var stamina: float


# --- References ---
@onready var mesh = $MeshInstance3D

func _ready():
	health = max_health
	stamina = max_stamina

func _physics_process(delta):
	handle_gravity(delta)
	handle_input(delta)
	update_stamina(delta)
	move_character(delta)
	check_fall_damage()

func handle_gravity(delta):
	if not is_on_floor():
		velocity.y -= GRAVITY * delta

func handle_input(delta):
	var input_dir = Input.get_axis("Kiri", "Kanan")

	# Lompat
	if Input.is_action_just_pressed("Lompat") and is_on_floor() and stamina >= 10:
		velocity.y = JUMP_VELOCITY
		stamina -= 10  # lompat juga butuh stamina

	# Movement horizontal
	if input_dir != 0 and stamina > 0:
		velocity.z = input_dir * SPEED
		# flip mesh
		mesh.scale.z = abs(mesh.scale.z) if input_dir > 0 else -abs(mesh.scale.z)
	else:
		velocity.z = move_toward(velocity.z, 0, SPEED)


func update_stamina(delta):
	# drain stamina saat bergerak
	if abs(velocity.z) > 0.1 and is_on_floor():
		stamina = max(stamina - STAMINA_DRAIN_RATE * delta, 0)
	#elif is_on_floor():
		## recover stamina saat diam
		#stamina = min(stamina + STAMINA_RECOVERY_RATE * delta, max_stamina)

func move_character(delta):
	move_and_slide()
	velocity.x = 0
	velocity.z = clamp(velocity.z, -SPEED, SPEED)

func check_fall_damage():
	if is_on_floor() and velocity.y < -2:
		take_damage(abs(velocity.y) * 2)  # damage tergantung kecepatan jatuh

func take_damage(amount):
	health -= amount
	health = max(health, 0)
	print("Health: ", health)
	if health <= 0:
		die()

func die():
	print("Player mati!")
	player_died.emit()

func recover_stamina(amount):
	stamina = min(stamina + amount, max_stamina)

func _integrate_forces(state):
	# Cegah rigidbody mendorong player
	for i in range(state.get_contact_count()):
		var collider = state.get_contact_collider_object(i)
		if collider is RigidBody3D:
			state.set_contact_velocity_at_position(i, Vector3.ZERO)
