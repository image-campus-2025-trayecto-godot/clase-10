extends Node

func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		print(event)


func _on_level_hidden() -> void:
	pass # Replace with function body.
