extends Node

signal player_died
signal level_completed

var is_game_over: bool = false
var is_paused: bool = false
var current_height: float = 0.0

@onready var player: Node3D = get_tree().get_first_node_in_group("player")

var game_over_scene := preload("res://scenes/ui/game_over_screen.tscn")
var win_scene := preload("res://scenes/ui/win_screen.tscn")
var pause_scene := preload("res://scenes/ui/pause_screen.tscn")
var settings_screen = preload("res://scenes/ui/settings_screen.tscn").instantiate()
var hud = preload("res://scenes/ui/hud.tscn").instantiate()
#var hudContainer = preload("res://scenes/ui/hud_container.tscn").instantiate()

var ui_layer
var pause_screen_instance


func _ready():
	add_to_group("game_manager")
	_validate_player()
	
	add_child(hud)
	ui_layer = get_tree().get_first_node_in_group("hud")
	if not ui_layer:
		push_warning("UI Layer belum dibuat! Buat CanvasLayer dengan group 'hud'.")

	
	# Pause Screen
	pause_screen_instance = pause_scene.instantiate()
	ui_layer.add_child(pause_screen_instance)
	pause_screen_instance.visible = false

	ui_layer.add_child(settings_screen)
	#player.player_died.connect(game_over)

	Engine.time_scale = 1
	print("Pause Screen sudah dibuat di HUD")


func _process(delta):
	if is_game_over:
		return

	if not player:
		_validate_player()

	if player:
		current_height = player.position.y
		update_hud()

	if Input.is_action_just_pressed("Pause") and not is_game_over:
		if pause_screen_instance:
			pause_screen_instance.show_pause()


# ======================================================
#                  GAME OVER
# ======================================================
func game_over():
	if is_game_over:
		return

	is_game_over = true
	print("Game Over!")
	player_died.emit()

	_freeze_world()
	_show_game_over()


func _show_game_over():
	if not ui_layer:
		print("UI Layer tidak ditemukan!")
		return

	var screen = game_over_scene.instantiate()
	ui_layer.add_child(screen)
	print("Game Over UI ditampilkan")


# ======================================================
#                 LEVEL COMPLETE
# ======================================================
func level_complete():
	if is_game_over:
		return

	is_game_over = true
	print("Level Complete!")
	level_completed.emit()

	_freeze_world()
	_show_win()


func _show_win():
	if not ui_layer:
		print("UI Layer tidak ditemukan!")
		return
	
	var screen = win_scene.instantiate()
	ui_layer.add_child(screen)
	print("Win UI ditampilkan")


# ======================================================
#               FREEZE GAME WORLD
# ======================================================
func _freeze_world():
	Engine.time_scale = 0

	if player:
		player.set_physics_process(false)
		player.set_process(false)

	# Freeze semua enemy / object lain yang punya group
	var freeze_nodes = get_tree().get_nodes_in_group("freeze_on_stop")
	for n in freeze_nodes:
		n.set_process(false)
		n.set_physics_process(false)


# ======================================================
#                 UPDATE HUD
# ======================================================
func update_hud():
	pass


# ======================================================
#           PLAYER VALIDATION
# ======================================================
func _validate_player():
	player = get_tree().get_first_node_in_group("player")
	if not player:
		print("Warning: Player not found!")
