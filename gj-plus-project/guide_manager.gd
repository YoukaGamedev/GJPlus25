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
	if not guide_ui:
		push_error("Guide UI belum diset!")
		return
	
	if guides.has(id):
		var data = guides[id]
		guide_ui.show_guide(data.title, data.desc, data.texture)
	else:
		push_error("Guide '%s' tidak ditemukan!" % id)

func hide():
	if guide_ui:
		guide_ui.hide_guide()
