extends Node2D
const TOWER = preload("res://tower/tower.tscn")
@onready var towers: Node2D = $Towers

func _ready():
	GameManager.tower_spawn_request_at.connect(on_tower_spawn_requested)
	GameManager.tower_placed.connect(func(tower):
		print("Tower spawned at: %s" % tower.global_position)
	)
	
func on_tower_spawn_requested(a_position: Vector2, cannon_scene):
	var tower = TOWER.instantiate()
	
	# tower.global_position no esta definida
	towers.add_child(tower)
	# aca se ejecuta tower._ready()
	#    -> aca se ejecuta GameManager.on_tower_spawn(self)
	# tower.global_position es = a la global_position de towers + tower.position
	tower.global_position = a_position
	# aca tower.global_position se configura
	tower.set_cannon(cannon_scene)
	tower.sold.connect(func():
		tower.queue_free()
	)
