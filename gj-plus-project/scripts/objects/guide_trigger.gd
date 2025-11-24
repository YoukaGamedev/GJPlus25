extends Area3D

@export var guide_id: String
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var label_3d: Label3D = $Label3D

var player_in_area: bool = false

func _ready():
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)
	label_3d.visible = false  # awalnya disembunyikan

func _on_body_entered(body):
	if body.is_in_group("player"):
		player_in_area = true
		label_3d.visible = true       # tampilkan label ("Press E to interact")
		animation_player.play("labelOpen") # opsional animasi label

func _on_body_exited(body):
	if body.is_in_group("player"):
		player_in_area = false
		animation_player.play("labelClose")
		await animation_player.animation_finished
		label_3d.visible = false

func _process(delta):
	if player_in_area and Input.is_action_just_pressed("Interact"):
		_open_guide()

func _open_guide():
	GameManager.set_time_scale(0) # pause game
	GuideManager.show(guide_id)
	queue_free()           # hapus area setelah digunakan
