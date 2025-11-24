extends CharacterBody3D

signal player_died

# --- Health & Stamina ---
@export var max_health: float = 100
@export var max_stamina: float = 100

# Power-up stamina
@export var powered_speed := 12.0
@export var powered_jump_velocity := 30.0

# --- References ---
@onready var body: Node3D = $Body
@onready var ray_cast_3d: RayCast3D = $RayCast3D
@onready var sounnd: AudioStreamPlayer3D = $Sounnd
@onready var ledge_indicator: Label3D = $RayCast3D/LedgeIndicator

# --- Constants ---
const GRAVITY = 30.0
const STAMINA_DRAIN_RATE = 2.0

# --- Ledge Grab / Climb ---
var is_ledge_grabbing := false
var can_ledge_grab: bool = false
var ledge_climb_height := 4.5
var ledge_up_speed := 4.0

# --- Flip / Facing ---
var target_scale_z := 1.0
var flip_speed := 10.0

# --- Movement ---
var base_speed := 7.0
var base_jump_velocity := 20.0
var current_speed: float
var current_jump_velocity: float

# --- Player Stats ---
var health: float
var stamina: float

# --- SFX ---
var jumpSound := preload("res://assets/audio/JUMP.mp3")
var powerUpSound := preload("res://assets/audio/eat-323883.mp3")
var runSound := preload("res://assets/audio/st2-footstep-sfx-323055.mp3")

func _ready():
	health = max_health
	stamina = 0
	current_speed = base_speed
	current_jump_velocity = base_jump_velocity
	ledge_indicator.visible = false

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
	check_ledge_grab()

# ==================================================
# POWER-UP (Speed & Jump saat stamina penuh)
# ==================================================
func update_power_up():
	if stamina >= max_stamina:
		current_speed = powered_speed
		current_jump_velocity = powered_jump_velocity
	else:
		current_speed = base_speed
		current_jump_velocity = base_jump_velocity

# ==================================================
# AREA LEDGE DETECTION (Baru)
# ==================================================
func _on_area_entered(area: Area3D) -> void:
	if area.is_in_group("ledge"):
		can_ledge_grab = true

func _on_area_exited(area: Area3D) -> void:
	if area.is_in_group("ledge"):
		can_ledge_grab = false

# ==================================================
# LEDGE GRAB SYSTEM
# ==================================================
func check_ledge_grab():
	if is_on_floor():
		ledge_indicator.visible = false
		return

	if velocity.y < 0 and ray_cast_3d.is_colliding():
		var collider = ray_cast_3d.get_collider()

		if collider and collider.is_in_group("ledge"):
			ledge_indicator.visible = true
			start_ledge_grab()
			return   # ← mencegah indicator dimatikan

# kalau tidak colliding / bukan ledge → hide
	ledge_indicator.visible = false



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
		play_sfx(jumpSound)
		return

	if Input.is_action_just_pressed("Lompat"):
		start_ledge_climb()
		play_sfx(jumpSound)

# ==================================================
# MOVEMENT & INPUT
# ==================================================
func handle_gravity(delta):
	if not is_on_floor():
		velocity.y -= GRAVITY * delta

func handle_input(delta):
	var input_dir = Input.get_axis("Kiri", "Kanan")

	# Lompat
	if Input.is_action_just_pressed("Lompat") and is_on_floor():
		velocity.y = current_jump_velocity
		play_sfx(jumpSound)

	# Gerak kiri-kanan
	if input_dir != 0:
		velocity.z = input_dir * current_speed
		target_scale_z = 1 if input_dir > 0 else -1
	else:
		velocity.z = move_toward(velocity.z, 0, current_speed)

# ==================================================
# STAMINA RECOVERY (Dari makanan)
# ==================================================
func recover_stamina(amount):
	stamina = clamp(stamina + amount, 0, max_stamina)
	play_sfx(powerUpSound)

# ==================================================
# MOVEMENT AKHIR
# ==================================================
func move_character(delta):
	move_and_slide()
	velocity.x = 0
	velocity.z = clamp(velocity.z, -current_speed, current_speed)

# ==================================================
# ANIMASI
# ==================================================
func update_animation():
	if not is_on_floor():
		body.jump()
	elif abs(velocity.z) > 0.2:
		body.run()
	else:
		body.idle()

# ==================================================
# SMOOTH FLIP
# ==================================================
func smooth_flip(delta):
	body.scale.z = lerp(body.scale.z, target_scale_z, delta * flip_speed)

	if target_scale_z == 1:
		ray_cast_3d.target_position = Vector3(0, 0, 1)
	else:
		ray_cast_3d.target_position = Vector3(0, 0, -1)

# ==================================================
# DAMAGE SYSTEM
# ==================================================
func take_damage(amount):
	health -= amount
	health = max(health, 0)

	if health <= 0:
		die()

func die():
	player_died.emit()
