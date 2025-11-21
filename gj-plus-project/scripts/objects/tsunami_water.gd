extends Area3D

# Konfigurasi
@export var rise_speed: float = 0.5  # meter per detik
@export var start_delay: float = 3.0  # delay sebelum naik
@export var start_height: float = -5.0

var is_rising: bool = false
var timer: float = 0.0

func _ready():
	position.y = start_height
	body_entered.connect(_on_body_entered)
	
	# Delay sebelum air mulai naik
	await get_tree().create_timer(start_delay).timeout
	is_rising = true

func _process(delta):
	if is_rising:
		position.y += rise_speed * delta
		timer += delta

func _on_body_entered(body):
	if body.is_in_group("player"):
		# Player terkena air - Game Over
		get_tree().call_group("game_manager", "game_over")
