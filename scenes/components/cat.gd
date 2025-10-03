extends Node2D
var hole : int = 0
@onready var animation_player = $AnimationPlayer

func _ready():
	animation_player.play("appear")

func destroy():
	queue_free()



func _on_animation_player_animation_finished(anim_name):
	if anim_name == "appear":
		await get_tree().create_timer(randf_range(0.5, 1.0)).timeout
		animation_player.play("disappear")
