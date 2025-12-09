extends Area2D


@onready var dialogue_label: Label = $Label

@export var dialogues := [
	"
	
	Hello there, fella!",
	"
	The weather’s really bad today, 
	isn’t it?",
	"
	Be careful out there 
	 the water’s rising fast!",
	"To survive, you’ll need to climb to the top 
	 it’s the only safe place 
	 when the flooding starts.",
	"
	
	To move, remember these controls:",
	"
	
	Press [W] or [↑] to jump.",
	"
	
	Press [A] or [←] to move left.",
	"
	
	Press [D] or [→] to move right.",
	"
	Now go, fella 
	 climb to the top and stay safe!"
]

var current_line := 0
var typing := false
var player_in_range := false
var dialogue_playing := false
var type_speed := 0.05      # seconds per letter
var line_delay := 3       # seconds between lines


func _ready():
	dialogue_label.visible = true


func _process(_delta):
	if player_in_range and Input.is_action_just_pressed("ui_accept") and not dialogue_playing:
		dialogue_label.visible = true
		dialogue_playing = true
		start_dialogue()


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		player_in_range = true


func _on_body_exited(body: Node2D) -> void:
	if body.is_in_group("player"):
		player_in_range = false
		dialogue_label.visible = false
		current_line = 0
		dialogue_playing = false


func start_dialogue() -> void:
	current_line = 0
	await play_next_line()


func play_next_line() -> void:
	while current_line < dialogues.size():
		await type_line(dialogues[current_line])
		current_line += 1
		await get_tree().create_timer(line_delay).timeout

	dialogue_label.visible = false
	dialogue_playing = false


func type_line(text: String) -> void:
	typing = true
	dialogue_label.text = ""
	for i in text.length():
		dialogue_label.text += text[i]
		await get_tree().create_timer(type_speed).timeout
	typing = false
