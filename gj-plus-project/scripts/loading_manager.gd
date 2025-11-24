extends Node

var loading_screen_scene := preload("res://scenes/ui/loading_screen.tscn")
var loading_layer: CanvasLayer
var loading_screen
var is_loading := false

var scene_paths = {
	"main_menu": "res://scenes/ui/main_menu.tscn",

	"level_1":  "res://scenes/levels/level_1.tscn",
	"level_2":  "res://scenes/levels/level_2.tscn",
	"level_3":  "res://scenes/levels/level_3.tscn",
	"level_4":  "res://scenes/levels/level_4.tscn",
	"level_5":  "res://scenes/levels/level_5.tscn",
	"level_6":  "res://scenes/levels/level_6.tscn",
	"level_7":  "res://scenes/levels/level_7.tscn",
	"level_8":  "res://scenes/levels/level_8.tscn",
	"level_9":  "res://scenes/levels/level_9.tscn",
	"level_10": "res://scenes/levels/level_10.tscn",
}


func _ready():
	await get_tree().process_frame

	# Buat CanvasLayer khusus untuk loading screen
	loading_layer = CanvasLayer.new()
	loading_layer.layer = 1000  # PASTI paling atas
	get_tree().root.add_child(loading_layer)

	# Tambahkan loading screen ke dalam layer itu
	loading_screen = loading_screen_scene.instantiate()
	loading_layer.add_child(loading_screen)

	loading_screen.visible = false

func has_scene(name: String) -> bool:
	return scene_paths.has(name)


func change_scene(target: String):
	if is_loading:
		return
	if not scene_paths.has(target):
		push_error("Scene '%s' tidak ditemukan di daftar!" % target)
		return

	_start_loading(scene_paths[target])


func _start_loading(path: String):
	is_loading = true
	loading_screen.start_loading()

	ResourceLoader.load_threaded_request(path)
	_poll_loading(path)


func _poll_loading(path: String) -> void:
	while true:
		var progress_array = []
		var status = ResourceLoader.load_threaded_get_status(path, progress_array)

		var progress = 0.0
		if progress_array.size() > 0:
			progress = progress_array[0]

		match status:
			ResourceLoader.ThreadLoadStatus.THREAD_LOAD_IN_PROGRESS:
				loading_screen.update_progress(progress)

			ResourceLoader.ThreadLoadStatus.THREAD_LOAD_LOADED:
				var packed = ResourceLoader.load_threaded_get(path)
				_finish_loading(packed)
				return

			ResourceLoader.ThreadLoadStatus.THREAD_LOAD_FAILED:
				push_error("Gagal memuat scene: %s" % path)
				is_loading = false
				return

		await get_tree().process_frame


func _finish_loading(packed_scene: PackedScene) -> void:
	get_tree().change_scene_to_packed(packed_scene)
	await get_tree().process_frame

	loading_screen.finish_loading()
	is_loading = false
