extends Area3D

@export var speed = 3.0
@export var move_direction = Vector3.RIGHT

func _ready():
	body_entered.connect(_on_body_entered)

func _process(delta):
	position += move_direction * speed * delta

func _on_body_entered(body):
	if body.name == "Player":
		get_tree().call_group("game_manager", "player_crashed")

func _on_visible_on_screen_notifier_3d_screen_exited() -> void:
	queue_free()
