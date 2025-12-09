extends Camera2D

@export var rise_speed: float = 18.0  # same as water speed
@onready var character_body_2d: CharacterBody2D = $"../CharacterBody2D"
@onready var player_2: CharacterBody2D = $player2

func _process(delta: float) -> void:
	# Camera always moves upward with the water
	global_position.y -= rise_speed * delta
	
	# If player jumps higher than camera, let camera catch up
	var player = get_parent().get_node("CharacterBody2D")  # adjust path
	if player == null:
		return 
	if player.global_position.y < global_position.y:
		global_position.y = player.global_position.y
	else:
		global_position.y = player.global_position.y
