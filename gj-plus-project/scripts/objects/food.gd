extends Area3D

@export var stamina_amount: float = 25.0
@export var despawn_time: float = 60.0   # waktu sebelum makanan hilang sendiri

@onready var timer: Timer = $"../Timer"

var velocity_y: float = 0.0

func _ready():
	connect("body_entered", Callable(self, "_on_body_entered"))

	# Set timer untuk auto despawn
	timer.wait_time = despawn_time
	timer.one_shot = true
	timer.connect("timeout", Callable(self, "_on_despawn_timeout"))
	timer.start()

func _on_body_entered(body):
	if body.name == "Player":
		body.recover_stamina(stamina_amount)
		$"..".queue_free()  # hapus makanan setelah dikoleksi

func _on_despawn_timeout():
	# Hapus makanan kalau timer habis dan belum diambil
		$"..".queue_free()
