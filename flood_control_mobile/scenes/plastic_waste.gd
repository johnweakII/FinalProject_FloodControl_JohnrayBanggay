extends AnimatedSprite2D
@export var rise_speed := 16.2
@onready var water: TileMapLayer = $"../../water"


func _process(delta: float) -> void:
	if water.start_rising:
		global_position.y -= rise_speed * delta
