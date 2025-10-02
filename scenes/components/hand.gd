extends Node2D
@onready var animation_player = $AnimationPlayer


func _process(delta):
	var mouse_pos = get_global_mouse_position()
	global_position = mouse_pos
	
func _unhandled_input(event):
	if event.is_action_pressed("scroll_up"):
		rotation_degrees += 90
	if event.is_action_pressed("scroll_down"):
		rotation_degrees -= 90
	if event.is_action_pressed("left_click"):
		animation_player.play("attack")


func _on_animation_player_animation_finished(anim_name):
	animation_player.play("RESET")
