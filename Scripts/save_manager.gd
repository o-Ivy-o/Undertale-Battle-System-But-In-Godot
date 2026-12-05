extends Node
#written with help from https://docs.godotengine.org/en/stable/tutorials/io/saving_games.html

const path = "user://save0.ut"

func _ready() -> void:
	load_game()

func save():
	if Global.Fun == 0:
		Global.Fun = randi_range(0,99)
	var save_dict = {
		name = Global.PlayerName,
		border = Global.border,
		theme = Global.BattleTheme,
		intro = Global.watchedintro,
		volume = Global.MusicVol,
		named = Global.SetName,
		love = Global.PlayerLove,
		fun = Global.Fun,
	}
	return save_dict

func reset_save_game():
	var file = FileAccess.open(path,FileAccess.WRITE)
	
	var data = {
		name = "CHARA",
		border = 0,
		theme = 0,
		intro = true,
		volume = 1,
		named = false,
		love = 1,
		fun = randi_range(0,99)
	}
	
	var json_string = JSON.stringify(data)
	
	file.store_line(json_string)

func save_game():
	var file = FileAccess.open(path,FileAccess.WRITE)
	
	var data = save()
	
	var json_string = JSON.stringify(data)
	
	file.store_line(json_string)

func load_game():
	if not FileAccess.file_exists(path):
		return
	
	var file = FileAccess.open(path,FileAccess.READ)
	while file.get_position() < file.get_length():
		var json_string = file.get_line()
		
		var json = JSON.new()
		
		var parse_result = json.parse(json_string)
		if not parse_result == OK:
			continue
		
		var data = json.data
		if data.has("name"):
			Global.PlayerName = data.name
		if data.has("border"):
			Global.border = data.border
		if data.has("theme"):
			Global.BattleTheme = data.theme
		if data.has("intro"):
			Global.watchedintro = data.intro
		if data.has("volume"):
			Global.MusicVol = data.volume
		if data.has("named"):
			Global.SetName = data.named
		if data.has("love"):
			Global.PlayerLove = data.love
		if data.has("fun"):
			Global.Fun = data.fun
		else:
			save_game()
