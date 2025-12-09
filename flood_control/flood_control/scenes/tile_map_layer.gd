extends TileMapLayer

@export var rise_speed := 30.0

var start_rising := false

func _process(delta: float) -> void:
	if start_rising:
		global_position.y -= rise_speed * delta
