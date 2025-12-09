extends CharacterBody2D

@onready var Music: AudioStreamPlayer2D = $AudioStreamPlayer2D
@onready var jumps: AudioStreamPlayer2D = $jumps

@onready var water: TileMapLayer = $"../water_container/water"

@onready var starting: Label = $"../press_to_start"
@onready var camera_2d: Camera2D = $"../Camera2D"

@onready var menu_2: Control = $"../Camera2D/menu2"

@onready var hud: Control = $"../Camera2D/HUD"
@onready var num_jump: Label = hud.get_node("Jump_boost/num_jump")
@onready var num_speed: Label = hud.get_node("speed_boost/num_speed")
@onready var num_shield: Label = hud.get_node("shield/num_shield")
@onready var num_use: Label = hud.get_node("umbrella_boost/num_use")
@onready var coins: Label = hud.get_node("coins/coins")

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var count: Label = $umbrella   # Label used for countdown
@onready var glide_timer: Timer = Timer.new()

@onready var shield: AnimatedSprite2D = $shield
@onready var speed: AnimatedSprite2D = $speed
@onready var jump_1: AnimatedSprite2D = $jump1

var speed_cd: bool=true
var jump_cd: bool=true

var speed_boost = 1.5
var jump_boost = 1.5

var shield_active: bool = false
@export var shield_duration: float = 5.0
var speed_uses = 3
var jump_uses = 2
var shield_uses = 1
var boost_duration = 3.0

var has_jumped := false
var SPEED = 130.0
var JUMP_VELOCITY = -400.0
var countdown := 5
var can_glide := true
var is_gliding := false
const JUMP_RELEASE_REDUCE = 0.2

func set_count(new_coin_count:int )->void:
	Global.coins=new_coin_count



func _on_coin_get_area_entered(area: Area2D) -> void:
	if area.is_in_group("coin"):
		Global.coins += 1


func update_hud()->void:
	num_speed.text = str(speed_uses)
	num_jump.text = str(jump_uses)
	num_shield.text = str(shield_uses)
	num_use.text=str(countdown)
	
func _ready() -> void:
	# Hide countdown at start
	count.visible = false
	hud = $"../Camera2D/HUD"
	num_jump = hud.get_node("Jump_boost/num_jump")
	num_speed = hud.get_node("speed_boost/num_speed")
	num_shield = hud.get_node("shield/num_shield")
	num_use = hud.get_node("umbrella_boost/num_use")
	num_use = hud.get_node("umbrella_boost/num_use")
	update_hud()

	glide_timer.wait_time = 0.5
	glide_timer.one_shot = false
	add_child(glide_timer)
	glide_timer.timeout.connect(_on_timer_timeout)


func _on_timer_timeout() -> void:
	if is_gliding and can_glide:
		countdown -= 1
		if countdown >= 0:
			count.text = str(countdown)
			num_use.text=str(countdown)

		if countdown <= 0:
			can_glide = false
			is_gliding = false
			glide_timer.stop()

			count.visible = false   # hide when time runs out

func _process(delta):
	coins.text = str(Global.coins)
	if Input.is_action_just_pressed("speed_boost") and speed_uses > 0 and speed_cd and Global.sell_speed==1:
		speed_uses -= 1
		num_speed.text = str(speed_uses)
		speed_cd=false
		apply_speed_boost()
		await get_tree().create_timer(3).timeout
		speed_cd=true
	if Input.is_action_just_pressed("jump_boost") and jump_uses > 0 and jump_cd and Global.sell_jump==1:
		jump_uses -= 1
		num_jump.text = str(jump_uses)
		jump_cd=false
		apply_jump_boost()
		await get_tree().create_timer(3).timeout
		jump_cd=true
	if Input.is_action_just_pressed("shield") and shield_uses > 0 and Global.sell_shield==1:
		shield_uses -= 1
		num_shield.text = str(shield_uses)
		shield_active = true
		shield.play("shield")
		shield.visible=true
		await get_tree().create_timer(shield_duration).timeout
		shield_active = false
		shield.visible=false

func is_shield_active() -> bool:
	return shield_active
func apply_speed_boost():
	SPEED *= speed_boost
	speed.play("speed")
	speed.visible=true
	await get_tree().create_timer(boost_duration).timeout
	speed.visible=false
	SPEED /= speed_boost  

func apply_jump_boost():
	JUMP_VELOCITY *= jump_boost
	jump_1.play("jump1")
	jump_1.visible=true
	await get_tree().create_timer(boost_duration).timeout
	JUMP_VELOCITY /= jump_boost
	jump_1.visible=false

func activate_shield():
	shield_active = true
	await get_tree().create_timer(boost_duration).timeout
	shield_active = false
	



func _physics_process(delta: float) -> void:
	# Gravity
	if not is_on_floor():
		velocity += get_gravity() * delta
		
		if is_gliding:
			sprite.play("umbrella")
		elif velocity.y < 0:
			sprite.play("jump")  # going upward
		elif velocity.y > 0:
			sprite.play("fall")  # going downward

	if Input.is_action_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		sprite.play("jump")
		jumps.play()
		if not has_jumped:
			has_jumped = true
			Global.start_timer()
			water.start_rising = true  
			starting.visible = false
	if Input.is_action_just_released("jump") and velocity.y < 0:
		velocity.y *= JUMP_RELEASE_REDUCE	

	if Input.is_action_pressed("glide") and not is_on_floor() and can_glide and Global.sell_umbrella==1:
		if not is_gliding:  
			is_gliding = true
			count.visible = true
			sprite.play("glide")
			count.text = str(countdown)
			num_use.text=str(countdown)
			if not glide_timer.is_stopped():
				glide_timer.stop()
			glide_timer.start()

		velocity.y = 40
	else:
		if is_gliding:  
			is_gliding = false
			glide_timer.stop()
			count.visible = false 


	var direction := Input.get_axis("left", "right")
	if direction:
		velocity.x = direction * SPEED
		if is_on_floor():
			sprite.play("run")
		sprite.flip_h = direction < 0
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		if is_on_floor():
			sprite.play("idle")

	move_and_slide()




func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		Global.pause=1
		body.die()

func die() -> void:
	Global.stop_timer()
	print("Player Died!")
	
	get_tree().paused = true
	menu_2.visible=true
