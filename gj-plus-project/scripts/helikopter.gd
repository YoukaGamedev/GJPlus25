extends Area3D

func _ready():
	body_entered.connect(_on_body_entered)


func _on_body_entered(body):
	if body.name == "Player":
		# Player mencapai zona selesai
		GameManager.level_complete()
