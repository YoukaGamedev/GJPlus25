extends Node

var ui: Control = null
var warning_active: bool = false

func register_ui(node: Control):
	ui = node

func show_warning():
	if ui and not warning_active:
		warning_active = true
		ui.show_warning()

func hide_warning():
	if ui:
		warning_active = false
		ui.hide_warning()
