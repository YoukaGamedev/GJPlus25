extends Area3D

signal ladder_entered
signal ladder_exited

func _on_body_entered(body):
	if body.is_in_group("Climber"):
		body._on_ladder_entered(self)

func _on_body_exited(body):
	if body.is_in_group("Climber"):
		body._on_ladder_exited(self)
