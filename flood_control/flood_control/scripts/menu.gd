extends Control

@onready var menu_2: Control = $"."
@onready var menu_3: Control = $"../Menu_3"


# Called when the node enters the scene tree for the first time.


func _on_play_pressed() -> void:
	Global.start_timer()
	get_tree().paused = false
	menu_2.visible=false
	Global.pause=0


func _on_exit_pressed() -> void:
	Global.save()
	get_tree().paused = false
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
	Global.pause=0

func _on_option_pressed() -> void:
	Global.pause=1
	menu_2.visible=false
	menu_3.visible=true
