extends Control
@onready var menu: Control = $"../Menu"
@onready var play: Button = $Play
@onready var menu_2: Control = $"."
@onready var jump_icon: Sprite2D = $Jump_boost/jump_icon
@onready var speed_icon: Sprite2D = $speed_boost/speed_icon
@onready var shield_icon: Sprite2D = $shield/shield_icon
@onready var umbrella_icon: Sprite2D = $umbrella_boost/umbrella_icon
@onready var num_jump: Label = $Jump_boost/num_jump
@onready var num_speed: Label = $speed_boost/num_speed
@onready var num_shield: Label = $shield/num_shield
@onready var num_use: Label = $umbrella_boost/num_use
@onready var coins: Label = $coins/coins
@onready var pause: Button = $pause


func _physics_process(delta: float) -> void:
	coins.text=str(Global.coins)
	if Global.pause==1:
		pause.disabled=true
	elif Global.pause==0:
		pause.disabled=false
	if Input.is_action_just_pressed("pause") and Global.pause==0:
		_on_pause_pressed()
	if Global.sell_speed==1:
		speed_icon.visible=true
	else:
		num_speed.text="🔒"
	if Global.sell_jump==1:
		jump_icon.visible=true
	else:
		num_jump.text="🔒"
	if Global.sell_shield==1:
		shield_icon.visible=true
	else:
		num_shield.text="🔒"
	if Global.sell_umbrella==1:
		umbrella_icon.visible=true
	else:
		num_use.text="🔒"




func _on_pause_pressed() -> void:
	Global.pause=1
	Global.stop_timer()
	get_tree().paused = true
	menu.visible=true
	
