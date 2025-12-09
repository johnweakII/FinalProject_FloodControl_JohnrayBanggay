extends Control
@onready var video: VideoStreamPlayer = $VideoStreamPlayer
@onready var lvl_3: TextureButton = $BUTTONSHOLDER/LVL3
@onready var lvl_2: TextureButton = $BUTTONSHOLDER/LVL2
@onready var lvl_4: TextureButton = $BUTTONSHOLDER/LVL4
@onready var lvl_5: TextureButton = $BUTTONSHOLDER/LVL5
@onready var loading_screen: Control = $loading_screen
@onready var lock_2: TextureRect = $BUTTONSHOLDER/LVL2/lock2
@onready var lock_3: TextureRect = $BUTTONSHOLDER/LVL3/lock3
@onready var lock_4: TextureRect = $BUTTONSHOLDER/LVL4/lock4
@onready var lock_5: TextureRect = $BUTTONSHOLDER/LVL5/lock5
@onready var pig2: TextureRect = $BUTTONSHOLDER/LVL2/TextureRect
@onready var pig3: TextureRect = $BUTTONSHOLDER/LVL3/TextureRect
@onready var pig4: TextureRect = $BUTTONSHOLDER/LVL4/TextureRect
@onready var pig5: TextureRect = $BUTTONSHOLDER/LVL5/TextureRect


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Global.lvl2==1:
		lvl_2.disabled=false
		lock_2.visible=false
		pig2.visible=true
	if Global.lvl3==1:
		lvl_3.disabled=false
		lock_3.visible=false
		pig3.visible=true
	if Global.lvl4==1:
		lvl_4.disabled=false
		lock_4.visible=false
		pig4.visible=true
	if Global.lvl5==1:
		lvl_5.disabled=false
		lock_5.visible=false
		pig5.visible=true

func _on_back_select_level_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")


func _on_lvl_1_pressed() -> void:
	
	Bg.stream_paused=true
	loading_screen.visible = true
	MusicPlayer.stream_paused = true
	
	await get_tree().create_timer(4.0).timeout
	get_tree().change_scene_to_file("res://scenes/platform1.tscn")


func _on_lvl_2_pressed() -> void:
	Bg.stream_paused=true
	loading_screen.visible = true
	MusicPlayer.stream_paused = true
	
	await get_tree().create_timer(4.0).timeout
	get_tree().change_scene_to_file("res://scenes/platform_2.tscn")
	


func _on_lvl_3_pressed() -> void:
	Bg.stream_paused=true
	loading_screen.visible = true
	MusicPlayer.stream_paused = true
	
	await get_tree().create_timer(4.0).timeout
	get_tree().change_scene_to_file("res://scenes/platform_3.tscn")


func _on_lvl_4_pressed() -> void:
	Bg.stream_paused=true
	loading_screen.visible = true
	MusicPlayer.stream_paused = true
	
	await get_tree().create_timer(4.0).timeout
	get_tree().change_scene_to_file("res://scenes/platform_4.tscn")


func _on_lvl_5_pressed() -> void:
	Bg.stream_paused=true
	loading_screen.visible = true
	MusicPlayer.stream_paused = true
	
	await get_tree().create_timer(4.0).timeout
	get_tree().change_scene_to_file("res://scenes/platform_5.tscn")
