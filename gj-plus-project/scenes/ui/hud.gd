extends CanvasLayer

@onready var label: Label = $Label

func _ready():
	# Hubungkan signal dari GameManager global
	GameManager.level_changed.connect(update_level)
	
	# Inisialisasi teks awal
	update_level(GameManager.current_level)

func update_level(level: int):
	label.text = "Level: %d" % level
