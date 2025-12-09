extends Control

@onready var menu_2: Control = $"."
@onready var menu_3: Control = $"../Menu_3"





func _on_restart_pressed() -> void:
	Global.pause=0
	Global.start_timer()
	get_tree().paused = false
	menu_2.visible=false
	get_tree().reload_current_scene()


func _on_exit_pressed() -> void:
	Global.pause=0
	Global.save()
	get_tree().paused = false
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
