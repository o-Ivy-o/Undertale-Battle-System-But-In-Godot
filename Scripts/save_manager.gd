extends Node
#written with help from https://docs.godotengine.org/en/stable/tutorials/io/saving_games.html

const path = "user://save0.ut"

func _ready() -> void:
	save_game()
	load_game()

func save():
	var save_dict = {
		name = Global.PlayerName,
		border = Global.border,
		theme = Global.BattleTheme,
		intro = Global.watchedintro,
		volume = Global.MusicVol,
		named = Global.SetName
	}
	return save_dict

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
		
		var save = json.data
		Global.PlayerName = save.name
		Global.border = save.border
		Global.BattleTheme = save.theme
		Global.watchedintro = save.intro
		Global.MusicVol = save.volume
		Global.SetName = save.named
