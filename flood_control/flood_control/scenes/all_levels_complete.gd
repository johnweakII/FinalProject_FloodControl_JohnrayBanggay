extends Control
@onready var label_4: Label = $Label4
@onready var timer_label: Label = $Label

func _process(delta: float) -> void:
	timer_label.text = Global.get_formatted_time()
	label_4.text=str(Global.coins)


func _on_exit_pressed() -> void:
	Global.reset_timer()
	visible=false
	get_tree().paused = false
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
