extends Node2D
@onready var animated_sprite_2d = $AnimatedSprite2D

func _process(delta):
	var mouse_pos = get_global_mouse_position()
	global_position = mouse_pos
	
func _unhandled_input(event):
	if event.is_action_pressed("scroll_up"):
		rotation_degrees += 90
	if event.is_action_pressed("scroll_down"):
		rotation_degrees -= 90
	if event.is_action_pressed("left_click"):
		animated_sprite_2d.play("attack")



func _on_animated_sprite_2d_animation_finished():
	animated_sprite_2d.play("idle")
