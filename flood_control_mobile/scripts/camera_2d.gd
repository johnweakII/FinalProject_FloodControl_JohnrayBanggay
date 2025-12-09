extends Camera2D


@onready var character_body_2d: CharacterBody2D = $"../CharacterBody2D"

func _process(delta: float) -> void:
	var player = get_parent().get_node("player2")
	if player == null:
		return 	  # adjust path
	if player.global_position.y < global_position.y:
		global_position.y = player.global_position.y
	else:
		global_position.y =player.global_position.y 
