extends Node2D
const TOWER = preload("res://tower/tower.tscn")
@onready var towers: Node2D = $Towers

func _ready():
	GameManager.tower_spawn_request_at.connect(on_tower_spawn_requested)
	
func on_tower_spawn_requested(a_position: Vector2, cannon_scene):
	var tower = TOWER.instantiate()
	towers.add_child(tower)
	tower.set_cannon(cannon_scene)
	tower.global_position = a_position
	tower.sold.connect(func():
		tower.queue_free()
	)
