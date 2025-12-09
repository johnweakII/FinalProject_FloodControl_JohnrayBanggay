extends Control
@onready var mainbuttons: VBoxContainer = $MAINBUTTONS

@onready var settingspanel: Panel = $SETTINGSPANEL
@onready var title: Label = $TITLE
@onready var sub_title: Label = $SUB_TITLE
@onready var shop: Button = $SHOP
@onready var instruction: Button = $INSTRUCTION
@onready var select_level: Control = $"."
@onready var credits: Control = $"."
@onready var shopscene: Control = $"."
@onready var instructionpanel: Panel = $INSTRUCTIONPANEL
@onready var version_1_0: Label = $VERSION1_0
@onready var loading_screen: Control = $loading_screen
@onready var settings: Button = $MAINBUTTONS/SETTINGS



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Global.load_data()
	Bg.stream_paused=false
	mainbuttons.visible = true
	settings.visible = true
	title.visible = true
	sub_title.visible = true
	shop.visible = true
	instruction.visible = true
	settingspanel.visible = false
	instructionpanel.visible = false

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	Global.load_data()


func _on_settings_pressed() -> void:
	mainbuttons.visible = false
	settings.visible = false
	title.visible = false
	sub_title.visible = false
	shop.visible = false
	instruction.visible = false
	version_1_0.visible = false
	settingspanel.visible = true
	
func _on_instruction_pressed() -> void:
	mainbuttons.visible = false
	settings.visible = false
	title.visible = false
	sub_title.visible = false
	shop.visible = false
	instruction.visible = false
	settingspanel.visible = false
	version_1_0.visible = false
	instructionpanel.visible = true
	
func _on_back_settings_pressed() -> void:
	_ready()

func _on_select_level_pressed():
	get_tree().change_scene_to_file("res://scenes/select_level.tscn")
	
func _on_credits_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/credits.tscn")
	
func _on_shop_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/shopscene.tscn")


func _on_continuebutton_pressed() -> void:
	_ready()
	
func _on_play_pressed() -> void:
	Bg.stream_paused=true
	loading_screen.visible = true
	MusicPlayer.stream_paused = true
	await get_tree().create_timer(4.0).timeout
	if Global.last_level==0 :
		get_tree().change_scene_to_file("res://scenes/platform1.tscn")
	if Global.last_level==1 :
		get_tree().change_scene_to_file("res://scenes/platform_2.tscn")
	if Global.last_level==2:
		get_tree().change_scene_to_file("res://scenes/platform_3.tscn")
	if Global.last_level==3:
		get_tree().change_scene_to_file("res://scenes/platform_4.tscn")
	if Global.last_level==4:
		get_tree().change_scene_to_file("res://scenes/platform_5.tscn")


func _on_quit_pressed() -> void:
	Global.save()
	get_tree().quit()
