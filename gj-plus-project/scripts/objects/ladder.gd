extends Node3D

@onready var area: Area3D = $LadderDetector

func _ready():
	# Masukkan ladder ke group agar player bisa mengenali
	add_to_group("Ladder")
