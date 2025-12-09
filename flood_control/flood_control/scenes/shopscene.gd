extends Control
@onready var shopscene: Control = $"."
@onready var back: Button = $back
@onready var label_2: Label = $AnimatedSprite2D/Label2
@onready var label1: Label = $BACKGROUND/BOXHOLDER/TextureRect2/sell_jump/Label
@onready var label2: Label = $BACKGROUND/BOXHOLDER/TextureRect3/sell_speed/Label
@onready var label3: Label = $BACKGROUND/BOXHOLDER/TextureRect4/sell_shield/Label
@onready var label4: Label = $BACKGROUND/BOXHOLDER/TextureRect5/sell_umbrella/Label
@onready var sold: AudioStreamPlayer2D = $sold
@onready var sell_jump: TextureButton = $BACKGROUND/BOXHOLDER/TextureRect2/sell_jump
@onready var sell_speed: TextureButton = $BACKGROUND/BOXHOLDER/TextureRect3/sell_speed
@onready var sell_shield: TextureButton = $BACKGROUND/BOXHOLDER/TextureRect4/sell_shield
@onready var sell_umbrella: TextureButton = $BACKGROUND/BOXHOLDER/TextureRect5/sell_umbrella




@onready var sold1: AnimatedSprite2D = $BACKGROUND/BOXHOLDER/TextureRect2/sell_jump/AnimatedSprite2D
@onready var sold2: AnimatedSprite2D = $BACKGROUND/BOXHOLDER/TextureRect3/sell_speed/AnimatedSprite2D
@onready var sold3: AnimatedSprite2D = $BACKGROUND/BOXHOLDER/TextureRect4/sell_shield/AnimatedSprite2D
@onready var sold4: AnimatedSprite2D = $BACKGROUND/BOXHOLDER/TextureRect5/sell_umbrella/AnimatedSprite2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	label_2.text=str(Global.coins)
	if Global.sell_jump==1:
		label1.text="sold"
		sold1.visible=false
	if Global.sell_speed==1:
		label2.text="sold"
		sold2.visible=false
	if Global.sell_shield==1:
		label3.text="sold"
		sold3.visible=false
	if Global.sell_umbrella==1:
		label4.text="sold"
		sold4.visible=false
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_back_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")


func _on_sell_jump_pressed() -> void:
	if Global.coins >= 10 and Global.sell_jump==0:
		sold.play()
		Global.coins-=10
		label_2.text=str(Global.coins)
		Global.sell_jump=1
		
		label1.text="sold"
		sold1.visible=false
		sell_jump.disabled=true
		Global.save()
		
	else:
		pass


func _on_sell_speed_pressed() -> void:
	if Global.coins >= 7 and Global.sell_speed==0:
		sold.play()
		Global.coins-=7
		label_2.text=str(Global.coins)
		Global.sell_speed=1
		
		label2.text="sold"
		sold2.visible=false
		sell_speed.disabled=true
		Global.save()
	else:
		pass

func _on_sell_shield_pressed() -> void:
	if Global.coins >= 5 and Global.sell_shield==0:
		sold.play()
		Global.coins-=5
		label_2.text=str(Global.coins)
		Global.sell_shield=1
		
		label3.text="sold"
		sold3.visible=false
		sell_shield.disabled=true
		Global.save()
	else:
		pass


func _on_sell_umbrella_pressed() -> void:
	if Global.coins >= 3 and Global.sell_umbrella==0:
		sold.play()
		Global.coins-=3
		label_2.text=str(Global.coins)
		Global.sell_umbrella=1
		label4.text="sold"
		sold4.visible=false
		sell_umbrella.disabled=true
		Global.save()
	else:
		pass
