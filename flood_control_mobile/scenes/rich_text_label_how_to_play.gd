extends RichTextLabel

@onready var version_1_0: Label = $"../../../VERSION1_0"
@export var monologue_text: String = """Welcome, citizen...

Your journey begins now, but listen carefully.

REMEMBER THESE CONTROL KEYS!

Press the ↑ Arrow to jump!
			[img=118x99]res://assets/CONTROLS/jump.png[/img]

Use the ← Arrow to move left.
			[img=155x118]res://assets/CONTROLS/runleft.png[/img]

Use the → Arrow to move right.
			[img=153x122]res://assets/CONTROLS/runright.png[/img]

Falling too fast? Hold the Glider...  
Open your umbrella and glide.  
			[img=149x87]res://assets/CONTROLS/umbrella.png[/img]

But take heed, hero—sometimes strength alone is not enough.

Need more power?  

Press [img=40x40]res://assets/CONTROLS/jump1.png[/img] to jump higher! 
			[img=75x287]res://assets/CONTROLS/jumphigher.png[/img]

Press [img=40x40]res://assets/CONTROLS/shield1.png[/img] to call upon your shield to protect yourself.  
			[img=145x110]res://assets/CONTROLS/shield.png[/img]

Press [img=40x40]res://assets/CONTROLS/speed1.png[/img] to dash with unstoppable speed!  
			[img=224x131]res://assets/CONTROLS/speedboost.png[/img]

Watch out! The water is rising—don’t get caught, or it’s game over!  
			[img=300x106]res://assets/CONTROLS/water.png[/img]

Your final goal?  
Reach the red flag and claim victory at the end of each level.  
			[img=183x106]res://assets/CONTROLS/flag.png[/img]

Now, citizen... step forward and let your legend begin.
"""

@export var typing_speed: float = 0.01  

var _accumulator: float = 0.0
var _index: int = 0
var _total_chars: int = 0
var _typing: bool = false  # ← start disabled
var _monologue_started: bool = false

@onready var continuebutton: Button = $"../CONTINUEBUTTON"

func _ready() -> void:
	bbcode_enabled = true
	scroll_active = true
	text = monologue_text
	visible_characters = 0
	_index = 0
	_accumulator = 0.0
	_total_chars = get_parsed_text().length()
	
	continuebutton.hide()
	continuebutton.pressed.connect(_on_continue_pressed)


func _process(delta: float) -> void:
	Global.load_data()
	if not _monologue_started:
		if version_1_0.visible == false: 
			_typing = true
			_monologue_started = true
		return
	
	if not _typing:
		return

	if Input.is_action_just_pressed("ui_accept"):
		visible_characters = -1
		_typing = false
		_show_continue_button()
		return

	_accumulator += delta
	if _accumulator >= typing_speed:
		_accumulator -= typing_speed
		_index += 1
		if _index <= _total_chars:
			visible_characters = _index
		else:
			visible_characters = -1
			_typing = false
			_show_continue_button()


func _show_continue_button() -> void:
	if Global.egg==0:

		Global.egg=1
		Global.save()
		
	continuebutton.show()

func _on_continue_pressed() -> void:
		
	version_1_0.visible = true
	get_tree().change_scene_to_file("res://scenes/MainMenu.tscn")
