extends Node
#var save_path="C:/Users/Lenovo/Documents/flood_control/savedata/variable.save"
var save_location="user://SaveFile.json"
var last_level=0
var game_timer: float = 0.0
var timer_running: bool = false
var egg: int=0
var coins: int = 0
var lvl2:int=0
var lvl3:int=0
var lvl4:int=0
var lvl5:int=0
var sell_jump:int=0
var sell_speed:int=0
var sell_shield:int= 0
var sell_umbrella:int=0
var pause=0
func save():
	var file= FileAccess.open(save_location,FileAccess.WRITE)
	file.store_var(game_timer)
	file.store_var(coins)
	file.store_var(lvl2)
	file.store_var(lvl3)
	file.store_var(lvl4)
	file.store_var(lvl5)
	file.store_var(sell_jump)
	file.store_var(sell_shield)
	file.store_var(sell_speed)
	file.store_var(sell_umbrella)
	file.store_var(last_level)
	file.store_var(egg)
	file.close()	

func load_data():
	if FileAccess.file_exists(save_location):
		var file=FileAccess.open(save_location,FileAccess.READ)
		game_timer=file.get_var(game_timer)
		coins=file.get_var(coins)
		lvl2 = file.get_var(lvl2)
		lvl3 = file.get_var(lvl3)
		lvl4 = file.get_var(lvl4)
		lvl5 = file.get_var(lvl5)
		sell_jump=file.get_var(sell_jump)
		sell_shield=file.get_var(sell_shield)
		sell_speed=file.get_var(sell_speed)
		sell_umbrella=file.get_var(sell_umbrella)
		last_level=file.get_var(last_level)
		egg=file.get_var(egg)
		file.close()
	else:
		coins=0
		lvl2=0
		lvl3=0
		lvl4=0
		lvl5=0
func _process(delta: float) -> void:
	MusicPlayer.stream_paused=true
	if timer_running:
		game_timer += delta

func start_timer() -> void:
	timer_running = true

func stop_timer() -> void:
	timer_running = false

func reset_timer() -> void:
	game_timer = 0.0

func get_formatted_time() -> String:
	var minutes = int(game_timer) / 60
	var seconds = int(game_timer) % 60
	return str(minutes).pad_zeros(2) + ":" + str(seconds).pad_zeros(2)
