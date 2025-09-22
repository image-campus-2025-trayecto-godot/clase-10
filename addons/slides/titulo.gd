@tool
extends WithActionList

@onready var animation_player: AnimationPlayer = $"../Input Events2/AnimationPlayer"


func entrar():
	action_list.actions = [
		Action.play_animation(animation_player, "1"),
		Action.play_animation(animation_player, "2"),
		Action.play_animation(animation_player, "3"),
		Action.play_animation(animation_player, "4"),
		Action.play_animation(animation_player, "5"),
		Action.play_animation(animation_player, "6"),
		Action.play_animation(animation_player, "7"),
	]
	animation_player.play("RESET")


@export var titulo: String :
	set(nuevo_titulo):
		titulo = nuevo_titulo
		if is_inside_tree():
			var hijo = get_child(0)
			if hijo is Label:
				hijo.text = titulo
				hijo.name = titulo
				name = titulo
