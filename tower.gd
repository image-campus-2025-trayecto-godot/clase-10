class_name Tower
extends Node2D

const DEFAULT_TIME_BETWEEN_SHOTS = 0.5

@onready var area_2d: Area2D = $Area2D
@onready var cannon: Node2D
@onready var shoot_timer: Timer = $ShootTimer
@export var cannon_scene: PackedScene
@onready var base: Sprite2D = $Base
@export var rotation_speed: float = 5.0
@onready var original_time_between_shots = time_between_shoots
@export var time_between_shoots: float = DEFAULT_TIME_BETWEEN_SHOTS :
	set(new_time_between_shoots):
		time_between_shoots = new_time_between_shoots
		if not is_node_ready():
			await ready
		shoot_timer.wait_time = time_between_shoots
		improve_fire_rate_button.text = "Mejorar velocidad de disparo (%s)" % time_between_shoots
@onready var sell_button: Button = %SellButton
@onready var input_area: Area2D = $InputArea
@onready var tower_menu: PanelContainer = %TowerMenu
@onready var improve_fire_rate_button: Button = %ImproveFireRate

signal sold

var enemies = []
var can_shoot: bool = true

func _ready() -> void:
	input_area.mouse_entered.connect(func():
		tower_menu.visible = true
	)
	input_area.mouse_exited.connect(func():
		tower_menu.visible = false
	)
	tower_menu.visible = false
	sell_button.pressed.connect(sell)
	improve_fire_rate_button.pressed.connect(improve_fire_rate)
	cannon = cannon_scene.instantiate()
	base.add_child(cannon)
	area_2d.area_entered.connect(on_area_entered)
	area_2d.area_exited.connect(on_area_exited)
	GameManager.tower_placed.emit(self)


func set_cannon(cannon_scene):
	if cannon:
		cannon.queue_free()
	cannon = cannon_scene.instantiate()
	base.add_child(cannon)

func on_area_entered(an_area: Area2D) -> void:
	enemies.push_back(an_area)

func on_area_exited(an_area: Area2D) -> void:
	enemies.erase(an_area)

func shoot() -> void:
	if enemies.is_empty():
		return
	can_shoot = false
	cannon.shoot()
	shoot_timer.start()
	await shoot_timer.timeout
	can_shoot = true

func _process(delta: float) -> void:
	if enemies.is_empty():
		return
	var closest_enemy = _closest_enemy()
	
	var direction_to_enemy: Vector2 = cannon.global_position.direction_to(closest_enemy.global_position)
	var target_rotation: float = direction_to_enemy.angle()
	cannon.global_rotation = rotate_toward(cannon.global_rotation, target_rotation, delta * rotation_speed)
	
	if can_shoot:
		shoot()

func _closest_enemy() -> Node2D:
	var closest_enemy: Node2D = enemies.front()
	for enemy: Node2D in enemies:
		if enemy.global_position.distance_squared_to(global_position) < closest_enemy.global_position.distance_squared_to(global_position):
			closest_enemy = enemy
	return closest_enemy
	
func sell():
	sold.emit()

func improve_fire_rate():
	time_between_shoots = move_toward(time_between_shoots, 0.1, 0.1)

func reset_tower():
	time_between_shoots = original_time_between_shots
