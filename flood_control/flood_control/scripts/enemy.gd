extends CharacterBody2D

@export var speed: float = 35.0
var direction: int = 1  
@onready var menu_2: Control = $"../Camera2D/menu2"
@onready var player: CharacterBody2D = $"../player2"

@onready var ray_left: RayCast2D = $RayCast2D
@onready var ray_right: RayCast2D = $RayCast2D2
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var ray_right1: RayCast2D = $RayCast2D4
@onready var ray_left1: RayCast2D = $RayCast2D3

func _physics_process(delta: float) -> void:

	if not is_on_floor():
		velocity.y += 800 * delta


	velocity.x = direction * speed
	move_and_slide()
	sprite.play("run")

	sprite.flip_h = direction < 0

	
	if not ray_left.is_colliding() and direction == -1 or ray_left1.is_colliding() and direction == -1:
		direction = 1
	elif not ray_right.is_colliding() and direction  == 1 or ray_right1.is_colliding() and direction  == 1:
		direction = -1


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		if body.has_method("is_shield_active") and body.is_shield_active():
			print("Shield blocked the hit!") 
			return
		else: 
			body.die()
