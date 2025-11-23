extends Area3D

@export var guide_id: String
@export var auto_hide: bool = false
@export var hide_delay: float = 2.0

func _ready():
	body_entered.connect(_on_body_entered)

func _on_body_entered(body):
	if body.is_in_group("player"):
		GuideManager.show(guide_id)
		Engine.time_scale = 0  # pause game ketika guide muncul
		queue_free()

		# Jika guide auto-hide
		if auto_hide:
			GuideManager.hide()
			Engine.time_scale = 1
