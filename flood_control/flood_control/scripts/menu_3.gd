extends Control
@onready var menu: Control = $"../Menu"
@onready var menu_3: Control = $"."
@onready var menu_2: Control = $"../menu2"


# Called when the node enters the scene tree for the first time.

func _on_exit_pressed() -> void:
	Global.pause=0
	menu.visible=true
	menu_3.visible=false
	
	
