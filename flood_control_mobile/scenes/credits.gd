extends Control

@onready var rich_text_label: RichTextLabel = $RichTextLabel
@onready var back: Button = $back
var rise:float=5.5
var scroll_speed: float = 30.0  
var v_scroll: ScrollBar

func _ready() -> void:
	# Enable BBCode
	
	rich_text_label.bbcode_enabled = true

	rich_text_label.text = """
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
[center][b]RESOURCES[/b][/center]
[center]CHATGPT[/center]
[center]itch.io[/center]
[center]pixilart.com[/center]
[center]CANVA[/center]
[center]Self-Customized Asset[/center]

[center][b]SPECIAL THANKS[/b][/center]
[center]To everyone who supported us![/center]

[center]-------------------------[/center]

[center]THANK YOU FOR PLAYING![/center]


[center][font_size=50]LEAD DEVELOPERS[/font_size][/center]


[table=3]

[cell][center][img=200x150]res://assets/PHOTOS/JAY.jpg[/img]
JAY VINCENT GRUTA[/center][/cell]

[cell][center][img=200x150]res://assets/PHOTOS/JOHNRAY.jpg[/img]
JOHNRAY BANGGAY[/center][/cell]

[cell][center][img=200x150]res://assets/PHOTOS/CARL.jpg[/img]
JOHN CARL MONACILLO[/center][/cell]

[cell][/cell][cell][/cell][cell][/cell] 
[cell][/cell][cell][/cell][cell][/cell]  
[cell][/cell][cell][/cell][cell][/cell]  
[cell][/cell][cell][/cell][cell][/cell]  
[cell][/cell][cell][/cell][cell][/cell]  
[cell][/cell][cell][/cell][cell][/cell]   

[cell][center][img=200x150]res://assets/PHOTOS/MARK.jpg[/img]
MARK RONWEL ZULETA[/center][/cell]

[cell][center][img=200x150]res://assets/PHOTOS/PAT.jpg[/img]
FATIMA ARNADO[/center][/cell]

[cell][center][img=200x150]res://assets/PHOTOS/EJ.jpg[/img]
EJ DAMOLO[/center][/cell]

[/table]


""" + "\n".repeat(50)  # Enough space to allow visible scrolling

	# Wait for RichTextLabel to finish layout before accessing scroll bar
	await get_tree().process_frame
	v_scroll = rich_text_label.get_v_scroll_bar()

	# Start at the top (top-to-bottom scroll)
	v_scroll.value = v_scroll.min_value

func _process(delta: float) -> void:
	rich_text_label.global_position.y-=rise*delta
	
	if v_scroll == null:
		return
	

	# Scroll down
	v_scroll.value += scroll_speed * delta

	# Reset to top when reaching bottom
	if v_scroll.value >= v_scroll.max_value:
		v_scroll.value = v_scroll.min_value

func _on_back_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")


func _on_back_2_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
