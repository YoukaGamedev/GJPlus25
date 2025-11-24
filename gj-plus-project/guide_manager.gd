extends Node

var guide_ui: Control
var guides := {}  # dictionary penyimpanan guide berdasarkan ID

func register_guide(id: String, title: String, desc: String, texture: Texture2D):
	guides[id] = {
		"title": title,
		"desc": desc,
		"texture": texture
	}

func show(id: String):
	if guides.has(id):
		var data = guides[id]
		guide_ui.show_guide(data.title, data.desc, data.texture)
