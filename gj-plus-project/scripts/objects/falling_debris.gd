extends Area3D

@export var fall_delay: float = 2.0
@export var damage_amount: float = 20.0

func _ready():
	# Delay sebelum debris aktif
	await get_tree().create_timer(fall_delay).timeout
	body_entered.connect(_on_body_entered)


func _on_body_entered(body):
	if body.name == "Player":
		body.take_damage(damage_amount)
