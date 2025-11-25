extends Area3D

@export var rise_speed: float = 0.7
@export var start_delay: float = 10.0
@export var start_height: float = -5.0

var is_rising: bool = false
var timer: float = 0.0

func _ready():
	position.y = start_height
	body_entered.connect(_on_body_entered)
	
	await get_tree().create_timer(start_delay).timeout
	is_rising = true


func _process(delta):
	if is_rising:
		position.y += rise_speed * delta
		timer += delta


func _on_body_entered(body):
	if body.name == "Player":
		GameManager.game_over()   # karena Autoload
