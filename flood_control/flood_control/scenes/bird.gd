extends AnimatedSprite2D

	

@export var speed: float = 130
@export var area_rect: Rect2 = Rect2(Vector2(400, 0), Vector2(300, 300)) 

var target: Vector2
@onready var sprite: AnimatedSprite2D = $"."

func _ready() -> void:
	pick_new_target()


func _process(delta: float) -> void:
	if target.distance_to(global_position) < 8: 
		pick_new_target()
	else:
		var dir = (target - global_position).normalized()
		global_position += dir * speed * delta
		if dir.x != 0:
			sprite.flip_h = dir.x < 0

func pick_new_target() -> void:
	var rand_x = randf_range(area_rect.position.x, area_rect.position.x + area_rect.size.x)
	var rand_y = randf_range(area_rect.position.y, area_rect.position.y + area_rect.size.y)
	target = Vector2(rand_x, rand_y)


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		if body.has_method("is_shield_active") and body.is_shield_active():
			print("Shield blocked the hit!") 
			return
		else: 
			body.die()
