extends Control

@export var canmoveindex = false
var index = 0
@export var maxindex = 1 #placeholder number for checking enemy amount later
@onready var buttons : Array = get_children()

func _process(delta: float) -> void:
	print(buttons)
	if canmoveindex:
		$"../MSoul".visible = true
		$"../../Buttons/Mercy".frame = 1
		var selectedbutton = buttons.get(index)
		$"../MSoul".position = Vector2(selectedbutton.position.x-10,selectedbutton.position.y+9)
		print($"../MSoul".visible)
		print($"../MSoul".position)
		
		if Input.is_action_just_pressed("Down"):
			if not index == maxindex:
				index += 1
				AudioHandler.snd_menumove.play()
		elif Input.is_action_just_pressed("Up"):
			if not index == 0:
				index -=1 
				AudioHandler.snd_menumove.play()
		elif Input.is_action_just_pressed("Back"):
			canmoveindex = false
			$"../../Buttons".canmoveindex = true
			$"../MSoul".visible = false
			$"../../MSoul".visible = true
			visible = false
			$"../Text".visible = true
			$"../Text".visible_characters = 0
			$"../Text/LetterTimer".start()
		elif Input.is_action_just_pressed("Accept"):
			match index:
				0:
					pass
				1:
					canmoveindex = false
					$"../MSoul".visible = false
					visible = false
					$"../Text".visible = true
					$"../SoulFlee/FleeAnimation".play("Flee")
					$"../..".battlemessag("I'm outta here...")
					$"../Text".position.x = 25
					AudioHandler.snd_escaped.play()
					AudioHandler.selectedBattleTheme.stop()
					await $"../SoulFlee/FleeAnimation".animation_finished
					$"../..".endbattle()
