extends PanelContainer
const TOWER_TO_SPAWN = preload("res://ui/tower_to_spawn.tscn")

@export var cannon_types: Dictionary[String, PackedScene] = {
	"Simple": preload("res://tower/cannons/cannon.tscn"),
	"Double": preload("res://tower/cannons/cannon_double.tscn"),
	"Rocket": preload("res://tower/cannons/cannon_rocket.tscn")
}
var cannon_textures: Dictionary[String, Texture] = {
	"Simple": preload("res://assets/kenney_tower-defense-top-down/PNG/Default size/towerDefense_tile249.png"),
	"Double": preload("res://assets/kenney_tower-defense-top-down/PNG/Default size/towerDefense_tile250.png"),
	"Rocket": preload("res://assets/kenney_tower-defense-top-down/PNG/Default size/towerDefense_tile291.png")
}

@onready var buttons_container: Control = $MarginContainer/HBoxContainer

func _ready() -> void:
	for button_name in cannon_types.keys():
		var button = TextureButton.new()
		buttons_container.add_child(button)
		button.texture_normal = cannon_textures[button_name]
		var cannon_scene = cannon_types[button_name]
		button.button_down.connect(func():
			on_button_pressed(cannon_scene)
		)

func on_button_pressed(cannon_scene) -> void:
	var tower_to_spawn = TOWER_TO_SPAWN.instantiate()
	add_child(tower_to_spawn)
	tower_to_spawn.cannon_scene = cannon_scene
