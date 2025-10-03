extends Node2D
@onready var marker_1 = $Marker1
@onready var marker_2 = $Marker2
@onready var marker_3 = $Marker3
@onready var marker_4 = $Marker4
@onready var marker_5 = $Marker5
@onready var marker_6 = $Marker6
const CAT = preload("uid://dndjfeibatr")
@onready var timer = $Timer


func spawn_cat():
	var chosen_hole = randi_range(1,6)
	var new_cat = CAT.instantiate()
	add_child(new_cat)
	match chosen_hole:
		1:
			new_cat.global_position = marker_1.global_position
			new_cat.hole = 1
		2:
			new_cat.global_position = marker_2.global_position
			new_cat.hole = 2
		3:
			new_cat.global_position = marker_3.global_position
			new_cat.hole = 3
		4:
			new_cat.global_position = marker_4.global_position
			new_cat.hole = 4
		5:
			new_cat.global_position = marker_5.global_position
			new_cat.hole = 5
		6:
			new_cat.global_position = marker_6.global_position
			new_cat.hole = 6
			


func _on_timer_timeout():
	spawn_cat()
	timer.wait_time = randf_range(2.0,3.0)
	timer.start()
