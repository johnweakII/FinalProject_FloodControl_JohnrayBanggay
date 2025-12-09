extends Area2D
@onready var Sound: AudioStreamPlayer2D = $coin_audio


func _on_body_entered(body: Node2D) -> void:
		var new_sound = Sound.duplicate()
		get_tree().current_scene.add_child(new_sound) # put sound in scene root
		new_sound.play()
		new_sound.finished.connect(func(): new_sound.queue_free())
		queue_free() # coin disappears instantly
