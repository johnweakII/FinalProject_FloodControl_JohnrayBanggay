extends AnimatedSprite2D

@export var speed: float = 170.0
@onready var detector: Area2D = $Area2D
@onready var player_2: CharacterBody2D = $"../player2"
@onready var complete: Control = $"../Camera2D/All_levels_complete"
@onready var collision: CollisionShape2D = $"../player2/CollisionShape2D"
var fleeing: bool = false
var flee_direction: Vector2 = Vector2.ZERO

func _ready() -> void:
	# Listen for player entering the area
	detector.body_entered.connect(_on_area_2d_body_entered)
	play("default") # play helicopter animation

func _process(delta: float) -> void:
	if fleeing:
		global_position += flee_direction * speed * delta



func flee() -> void:
	fleeing = true
	var angle = deg_to_rad(160) if randf() < 0.5 else deg_to_rad(160)
	flee_direction = Vector2(cos(angle), -sin(angle)).normalized()


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("player") and not fleeing:
		await get_tree().create_timer(0.5).timeout
		player_2.visible=false
		player_2.SPEED=0
		player_2.JUMP_VELOCITY=0
		await get_tree().create_timer(0.3).timeout
		flee()
		await get_tree().create_timer(4.0).timeout
		get_tree().paused = true
		Global.stop_timer()
		complete.visible=true
		collision.disabled=false
		player_2.visible=true
