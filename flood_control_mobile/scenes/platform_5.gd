extends Node2D
@onready var hud: Control = $Camera2D/HUD
@onready var video: VideoStreamPlayer = $Camera2D/VideoStreamPlayer
@onready var level: Label = hud.get_node("Level")
@onready var loading_screen: Control = $Camera2D/loading_screen
@onready var menu_4: Control = $Camera2D/menu_4
@onready var complete: Control = $Camera2D/All_levels_complete


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Global.last_level=4
	level.text="Level - 5"

func _on_finish_body_entered(body: Node2D) -> void:
	
	if body.is_in_group("player"):
		Global.pause=1
		await get_tree().create_timer(1.0).timeout
		get_tree().paused = true
		Global.stop_timer()
		complete.visible=true

func _process(delta):
	
	MusicPlayer.stream_paused = false
	Bg.stream_paused = true
	loading_screen.visible=false
	Rain.stream_paused = false			
