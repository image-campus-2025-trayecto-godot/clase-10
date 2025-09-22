extends CharacterBody2D

func _input_event(viewport: Viewport, event: InputEvent, shape_idx: int) -> void:
	print("Evento escuchado por %s: %s: " % [name, event])
