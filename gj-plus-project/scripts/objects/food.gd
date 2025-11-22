extends Area3D

@export var stamina_amount: float = 25.0

var velocity_y: float = 0.0

func _ready():
	connect("body_entered", Callable(self, "_on_body_entered"))

func _on_body_entered(body):
	if body.name == "Player":
		body.recover_stamina(stamina_amount)
		$"..".queue_free()  # hapus makanan setelah dikoleksi
