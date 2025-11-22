extends Control

@onready var label  = $VBoxContainer/Label
@onready var bar    = $VBoxContainer/ProgressBar
@onready var debug_label: Label = $Debug  # teks debug

func _ready():
	visible = false
	bar.value = 0.0
	debug_label.text = ""


func start_loading():
	visible = true
	bar.value = 0.0
	label.text = "Loading..."
	debug_label.text = "▶ Start Loading\n"
	mouse_filter = MOUSE_FILTER_STOP


func update_progress(p):
	var percent = p * 100.0
	bar.value = percent

	label.text = "Loading... %d%%" % int(percent)

	# Update debug
	debug_label.text = (
		"Progress raw: %.3f\n"
		+ "Percent: %d%%"
	) % [p, int(percent)]


func finish_loading():
	bar.value = 100
	label.text = "Loaded!"

	debug_label.text += "\n✔ Finish Loading"

	await get_tree().create_timer(0.3).timeout
	
	visible = false
	mouse_filter = MOUSE_FILTER_IGNORE
	debug_label.text += "\n▶ Hidden Screen\n"
