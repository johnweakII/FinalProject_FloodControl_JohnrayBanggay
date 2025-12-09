extends TileMapLayer

@export var speed := 100.0

var start_rising := false

func _process(delta: float) -> void:
	if start_rising:
		position.y -= speed * delta
		
