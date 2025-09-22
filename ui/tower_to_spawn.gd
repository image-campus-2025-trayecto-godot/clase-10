extends Node2D
const TOWER = preload("res://tower/tower.tscn")

var cannon_scene: PackedScene

func _process(delta: float) -> void:
	global_position = get_global_mouse_position()
	if Input.is_action_just_released("click"):
		GameManager.spawn_tower_at(global_position, cannon_scene)
		queue_free()
