extends Control

func _gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.is_pressed() and event.button_index == MOUSE_BUTTON_LEFT:
			print("Se hizo click. Detectado por %s" % name)
			get_tree().paused = !get_tree().paused
			get_viewport().set_input_as_handled()
