extends Control
@onready var loading_screen: Control = $"../loading_screen"
@onready var menu_4: Control = $"."
@onready var exit: Control = $"./exit"

# Called when the node enters the scene tree for the first time.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_next_level_pressed() -> void:
	Global.pause=0
	if Global.last_level==1:
		loading_screen.visible=true
		MusicPlayer.stream_paused = true
		exit.disabled=true
		await get_tree().create_timer(4.0).timeout
		exit.disabled=false
		loading_screen.visible=false
		get_tree().paused = false
		menu_4.visible=false
		get_tree().change_scene_to_file("res://scenes/platform_2.tscn")
	if Global.last_level==2:
		loading_screen.visible=true
		MusicPlayer.stream_paused = true
		exit.disabled=true
		await get_tree().create_timer(4.0).timeout
		exit.disabled=false
		loading_screen.visible=false
		get_tree().paused = false
		menu_4.visible=false
		get_tree().change_scene_to_file("res://scenes/platform_3.tscn")
	if Global.last_level==3:
		loading_screen.visible=true
		MusicPlayer.stream_paused = true
		exit.disabled=true
		await get_tree().create_timer(4.0).timeout
		exit.disabled=false
		loading_screen.visible=false
		get_tree().paused = false
		menu_4.visible=false
		get_tree().change_scene_to_file("res://scenes/platform_4.tscn")
	if Global.last_level==4:
		loading_screen.visible=true
		MusicPlayer.stream_paused = true
		exit.disabled=true
		await get_tree().create_timer(4.0).timeout
		exit.disabled=false
		loading_screen.visible=false
		get_tree().paused = false
		menu_4.visible=false
		get_tree().change_scene_to_file("res://scenes/platform_5.tscn")



func _on_exit_pressed() -> void:
	Global.pause=0
	Global.save()
	get_tree().paused = false
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
