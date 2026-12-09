extends Control

var index = 0
const maxindex = 4
@export var cmi : bool
var adjst = false
@export var p : PackedScene

func _ready() -> void:
	match Global.Season:
		0:
			$Friskchristmas.visible = false
		1:
			$Friskchristmas.visible = false
			$Leaflitter.visible = true
		2:
			$Friskchristmas.visible = true

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if index == 3 and not adjst and cmi:
		if not AudioHandler.selectedBattleTheme.playing:
			AudioHandler.selectedBattleTheme.play()
			AudioHandler.selectedBattleTheme
			AudioHandler.settingsmenu.stream_paused = true
		$BattleSong.text = "Battle Theme: " + str(Global.BattleThemeName)+" (Playing)"
	elif index != 3 and cmi:
		AudioHandler.selectedBattleTheme.stop()
		if not AudioHandler.settingsmenu.playing:
			AudioHandler.settingsmenu.stream_paused = false
	elif adjst:
		AudioHandler.selectedBattleTheme.stop()
		AudioHandler.settingsmenu.stream_paused = false
	$Exit.label_settings.font_color = Color(Color.WHITE)
	$MusicVol.label_settings.font_color = Color(Color.WHITE)
	$Border.label_settings.font_color = Color(Color.WHITE)
	$BattleSong.label_settings.font_color = Color(Color.WHITE)
	$LOVE.label_settings.font_color = Color(Color.WHITE)
	$MusicVol.text = "Master Volume: " + str(Global.MusicVol)
	$Border.text = "Border: " + str(Global.BorderName)
	if index != 3 or adjst:
		$BattleSong.text = "Battle Theme: " + str(Global.BattleThemeName)
	$LOVE.text = "LOVE: " + str(Global.PlayerLove)
	$Credit.visible = false
	if Global.BattleThemeName == "Polite Buster":
		$Credit.visible = true
		$Credit.text = "* Polite Buster by Alice:
https://soundcloud.com/aarctoid"
	elif Global.BattleThemeName == "Enemy Imminent":
		$Credit.visible = true
		$Credit.text = "* Enemy Imminent by Maisy"
	if Input.is_action_just_pressed("Down") and cmi and index != maxindex:
		index += 1
		
		AudioHandler.snd_menumove.play()
		#print(index)
	elif Input.is_action_just_pressed("Up") and cmi and index != 0:
		index -= 1
		AudioHandler.snd_menumove.play()
		#print(index)
	elif Input.is_action_just_pressed("Accept") and cmi:
		if index > 0:
			AudioHandler.snd_select.play()
			cmi = false
			adjst = true
		else:
			$Particle/ParticleTimer.stop()
			SaveManager.save_game()
			cmi = false
			AudioHandler.snd_select.play()
			hide()
			$"../Main Menu".show()
			$"..".canindex = true
			AudioHandler.settingsmenu.stop()
			AudioHandler.menu.stream_paused = false
	elif Input.is_action_just_pressed("Left") and adjst:
		match index:
			1:
				if Global.border != 0:
					Global.border -= 1
					AudioHandler.snd_menumove.play()
				else:
					AudioHandler.snd_cantselect.play()
			2:
				if Global.MusicVol > 0.1:
					AudioHandler.snd_menumove.play()
					Global.MusicVol -= .1
				else:
					AudioHandler.snd_cantselect.play()
			3:
				if Global.BattleTheme > 0:
					Global.BattleTheme -= 1
					AudioHandler.snd_menumove.play()
				else:
					AudioHandler.snd_cantselect.play()
			4:
				if Global.PlayerLove > 1:
					Global.PlayerLove -= 1
					AudioHandler.snd_menumove.play()
				else:
					AudioHandler.snd_cantselect.play()
	elif Input.is_action_just_pressed("Right") and adjst:
		match index:
			1:
				if Global.border < Global.GlobalMaxBorder:
					Global.border += 1
					AudioHandler.snd_menumove.play()
				else:
					AudioHandler.snd_cantselect.play()
			2:
				if Global.MusicVol < 2:
					Global.MusicVol += .1
					AudioHandler.snd_menumove.play()
				else:
					AudioHandler.snd_cantselect.play()
			3:
				if Global.BattleTheme < Global.MaxBattleTheme:
					Global.BattleTheme += 1
					AudioHandler.snd_menumove.play()
				else:
					AudioHandler.snd_cantselect.play()
			4:
				if Global.PlayerLove < 20:
					Global.PlayerLove += 1
					AudioHandler.snd_menumove.play()
				else:
					AudioHandler.snd_cantselect.play()
	elif Input.is_action_just_pressed("Back") and adjst:
		adjst = false
		cmi = true
		
	match index:
		0:
			$Exit.label_settings.font_color = Color(Color.YELLOW)
		1:
			$Border.label_settings.font_color = Color(Color.YELLOW)
		2:
			$MusicVol.label_settings.font_color = Color(Color.YELLOW)
		3:
			$BattleSong.label_settings.font_color = Color(Color.YELLOW)
		4:
			$LOVE.label_settings.font_color = Color(Color.YELLOW)


func _on_particle_timer_timeout() -> void:

		var particle = p.instantiate()
		
		var location = $Particle/PathFollow2D
		location.progress_ratio = randf()
		
		particle.position = location.position
		
		var direction = location.rotation + PI / 2
		
		direction += randf_range(-PI/ 4, PI / 4)
		particle.rotation = direction
		
		var velo = Vector2(randf_range(90,90),0.0)
		particle.linear_velocity = velo.rotated(direction)
		
		
		add_child(particle)
