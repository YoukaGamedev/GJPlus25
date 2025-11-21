extends RigidBody3D

@export var damage: int = 1
@export var fall_delay: float = 2.0

func _ready():
	await get_tree().create_timer(fall_delay).timeout
	freeze = false  # Mulai jatuh
	
	body_entered.connect(_on_body_entered)

func _on_body_entered(body):
	if body.is_in_group("player"):
		get_tree().call_group("game_manager", "game_over")
	
	# Hancurkan debris setelah hit
	queue_free()
