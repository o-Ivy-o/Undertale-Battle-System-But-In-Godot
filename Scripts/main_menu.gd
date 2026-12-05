extends Control

var index : int = 0
var maxindex : int 
var canindex : bool = true

#when scene gets created
func _ready() -> void:
	$LOADING.visible = false
	AudioHandler.menu.play()
	maxindex = $"Main Menu/Buttons".get_child_count() -1
	showmenu()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("Down"):
		if index != maxindex and canindex:
			index += 1
			
			AudioHandler.snd_menumove.play()
			#print(maxindex)
	elif Input.is_action_just_pressed("Up"):
		if index != 0 and canindex:
			index -= 1
			AudioHandler.snd_menumove.play()
			#print(maxindex)
	if Input.is_action_just_pressed("Accept") and canindex:
		match index:
			0:
				AudioHandler.menu.stop()
				AudioHandler.snd_select.play()
				$".".hide()
				canindex = false
				match Global.Fun:
					66:
						if OS.is_debug_build():
							Global.Fun = 66
						else:
							Global.Fun = 0
						get_tree().change_scene_to_file("res://Scenes/rm_egg.tscn")
						SaveManager.save_game()
					_:
						get_tree().change_scene_to_file("res://Scenes/battle_system.tscn")
			1:
				AudioHandler.snd_select.play()
				hidemenu()
				showsettings()
				AudioHandler.checktime()
				AudioHandler.menu.stream_paused = true
				AudioHandler.mus_harpnoise.play()
				get_tree().create_timer(1).timeout.connect(AudioHandler.settingsmenu.play)
				canindex = false
				$"Settings Menu/AnimationPlayer".play("reveal")
				$"Settings Menu/Particle/ParticleTimer".start()
			3:
				AudioHandler.snd_select.play()
				canindex = false
				await AudioHandler.snd_select.finished
				#print("closing game")
				get_tree().quit()
			2:
				SaveManager.reset_save_game()
				SaveManager.load_game()
				get_tree().change_scene_to_file("res://Scenes/intro.tscn")
				AudioHandler.menu.stop()
	#show selection for main menu
	for i in $"Main Menu/Buttons".get_children():
		if i.name == str(index):
			i.modulate = Color.YELLOW
		else:
			i.modulate = Color.WHITE

func showmenu():
	$"Main Menu".visible = true
func hidemenu():
	$"Main Menu".visible = false

func hidesettings():
	$"Settings Menu".visible = false
	$"Settings Menu".cmi = false
	
func showsettings():
	$"Settings Menu".visible = true
	await get_tree().create_timer(1).timeout
	$"Settings Menu".cmi = true
	
