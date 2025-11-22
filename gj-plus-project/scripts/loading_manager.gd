extends Node

var loading_screen_scene := preload("res://scenes/ui/loading_screen.tscn")
var loading_screen
var is_loading := false


var scene_paths = {
	"main_menu": "res://scenes/ui/main_menu.tscn",
	"level_1": "res://scenes/levels/level_1.tscn",
}

func _ready():
	await get_tree().process_frame  # <- beri root waktu selesai load

	loading_screen = loading_screen_scene.instantiate()
	loading_screen.add_to_group("loading_ui")
	get_tree().root.add_child(loading_screen)
	loading_screen.visible = false


func change_scene(target: String):
	if is_loading:
		return
	if not scene_paths.has(target):
		push_error("Scene '%s' tidak ditemukan di daftar!" % target)
		return

	var path = scene_paths[target]
	_start_loading(path)

func _start_loading(path: String):
	is_loading = true
	loading_screen.start_loading()

	# Request load di background thread
	ResourceLoader.load_threaded_request(path)

	# Mulai polling status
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

		# tunggu satu frame (saat idle) sebelum poll ulang
		await get_tree().process_frame


func _finish_loading(packed_scene: PackedScene) -> void:
	get_tree().change_scene_to_packed(packed_scene)
	 #Tunggu satu frame agar scene sudah aktif
	await get_tree().scene_changed
	loading_screen.finish_loading()
	is_loading = false
