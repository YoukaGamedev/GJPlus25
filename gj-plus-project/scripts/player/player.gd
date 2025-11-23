extends CharacterBody3D

signal player_died

# --- Movement Constants ---
var base_speed := 7.0
var base_jump_velocity := 20.0

# Nilai power-up saat stamina penuh
@export var powered_speed := 12.0
@export var powered_jump_velocity := 30.0

const GRAVITY = 30.0
const STAMINA_DRAIN_RATE = 2.0
# STAMINA_RECOVERY_RATE dihapus karena stamina tidak regen otomatis

# Ledge Grab / Climb
var is_ledge_grabbing := false
var ledge_climb_height := 4.5
var ledge_up_speed := 4.0

# --- Health & Stamina ---
@export var max_health: float = 100
@export var max_stamina: float = 100

var health: float
var stamina: float

# Kecepatan & jump saat ini
var current_speed: float
var current_jump_velocity: float

# --- References ---
@onready var body: Node3D = $Body
@onready var ray_cast_3d: RayCast3D = $RayCast3D
@onready var sounnd: AudioStreamPlayer = $Sounnd

# --- Flip Smooth ---
var target_scale_z := 1.0
var flip_speed := 10.0

var jumpSound := preload("res://assets/audio/JUMP.mp3")


func _ready():
	health = max_health
	stamina = 10  # mulai dari 0
	current_speed = base_speed
	current_jump_velocity = base_jump_velocity

func play_sfx(stream: AudioStream):
	sounnd.stream = stream
	sounnd.play()

func _physics_process(delta):
	if is_ledge_grabbing:
		handle_ledge_grab(delta)
		return

	handle_gravity(delta)
	handle_input(delta)
	update_power_up()
	move_character(delta)
	update_animation()
	smooth_flip(delta)
	check_fall_damage()
	check_ledge_grab()

# ===========================================
# POWER-UP BERDASARKAN STAMINA
# ===========================================
func update_power_up():
	if stamina >= max_stamina:
		# stamina penuh → aktifkan power-up
		current_speed = powered_speed
		current_jump_velocity = powered_jump_velocity
	else:
		# stamina kurang → kembali ke normal
		current_speed = base_speed
		current_jump_velocity = base_jump_velocity

# ===========================================
# LEDGE GRAB SYSTEM
# ===========================================
func check_ledge_grab():
	if is_on_floor():
		return
	if velocity.y < 0 and ray_cast_3d.is_colliding():
		var hit_normal = ray_cast_3d.get_collision_normal()
		if abs(hit_normal.z) > 0.7:
			start_ledge_grab()

func start_ledge_grab():
	is_ledge_grabbing = true
	velocity = Vector3.ZERO
	body.climbing()

func start_ledge_climb():
	body.climbingUp()
	var start_pos = global_transform.origin
	var end_pos = start_pos + Vector3(0, ledge_climb_height, 0)
	var tween = get_tree().create_tween()
	tween.tween_property(self, "global_transform:origin", end_pos, 0.3).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
	tween.connect("finished", Callable(self, "_finish_ledge_climb"))

func _finish_ledge_climb():
	is_ledge_grabbing = false
	body.idle()

func ledge_jump(dir):
	is_ledge_grabbing = false
	velocity = Vector3(
		0,
		current_jump_velocity,
		-current_speed * 1.2 * dir
	)
	body.jump()

func handle_ledge_grab(delta):
	velocity = Vector3.ZERO
	var input_dir = Input.get_axis("Kiri", "Kanan")
	if input_dir != 0 and Input.is_action_just_pressed("Lompat"):
		ledge_jump(input_dir)
		return
	if Input.is_action_just_pressed("Lompat"):
		start_ledge_climb()

# ===========================================
# MOVEMENT & INPUT
# ===========================================
func handle_gravity(delta):
	if not is_on_floor():
		velocity.y -= GRAVITY * delta

func handle_input(delta):
	var input_dir = Input.get_axis("Kiri", "Kanan")

	# Lompat
	if Input.is_action_just_pressed("Lompat") and is_on_floor():
		# hanya boleh lompat jika stamina > 0 (atau bisa sesuaikan)
		if stamina > 0:
			velocity.y = current_jump_velocity
			play_sfx(jumpSound)
			# bisa potong stamina saat lompat, misalnya:
			#stamina = max(stamina - 10, 0)
		else:
			# tidak lompat jika stamina = 0, atau bisa tetap lompat tapi normal
			return

	# Jalan
	if input_dir != 0 and stamina > 0:
		velocity.z = input_dir * current_speed
		target_scale_z = 1 if input_dir > 0 else -1
		# saat berjalan, stamina berkurang
		#stamina = max(stamina - STAMINA_DRAIN_RATE * delta, 0)
	else:
		velocity.z = move_toward(velocity.z, 0, current_speed)

# ===========================================
# STAMINA POWER-UP / ISI
# ===========================================
func recover_stamina(amount):
	# dipanggil misal dari makanan
	stamina = clamp(stamina + amount, 0, max_stamina)

# ===========================================
# MOVEMENT
# ===========================================
func move_character(delta):
	move_and_slide()
	velocity.x = 0
	velocity.z = clamp(velocity.z, -current_speed, current_speed)

# ===========================================
# ANIMATION
# ===========================================
func update_animation():
	if not is_on_floor():
		body.jump()
	elif abs(velocity.z) > 0.2:
		body.run()
	else:
		body.idle()

func smooth_flip(delta):
	body.scale.z = lerp(body.scale.z, target_scale_z, delta * flip_speed)
	if target_scale_z == 1:
		ray_cast_3d.target_position = Vector3(0, 0, 1)
	else:
		ray_cast_3d.target_position = Vector3(0, 0, -1)

# ===========================================
# DAMAGE SYSTEM
# ===========================================
func check_fall_damage():
	if is_on_floor() and velocity.y < -10:
		take_damage(abs(velocity.y) * 2)

func take_damage(amount):
	health -= amount
	health = max(health, 0)
	if health <= 0:
		die()

func die():
	player_died.emit()
