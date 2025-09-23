extends Node

signal enemy_died(enemy)
signal score_changed(new_score)
signal tower_spawn_request_at(a_position, cannon_scene)
signal tower_placed(tower)

var score: int = 0

func an_enemy_died(enemy):
	score += enemy.score
	score_changed.emit(score)
	enemy_died.emit(enemy)

func spawn_tower_at(a_position: Vector2, cannon_scene: PackedScene):
	tower_spawn_request_at.emit(a_position, cannon_scene)
