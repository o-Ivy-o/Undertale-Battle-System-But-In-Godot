extends Control

@export var canmoveindex = false
var index = 0
@export var maxindex = Global.Inventory.size() -1
@export var page = 0
@onready var buttons : Array = get_children()
@onready var selectedbutton
@export var caninteract : bool = false

func _process(_delta: float) -> void:
	print(buttons)
	if canmoveindex:
		maxindex = Global.Inventory.size()-1
		$"../MSoul".visible = true
		$"../../Buttons/Item".frame = 1
		match page:
			0:
				selectedbutton = buttons.get(index)
				for x in range(buttons.size()):
					if Global.Inventory.size() -1 >= x:
						buttons.get(x).set_meta("active",true)
					else:
						buttons.get(x).set_meta("active",false)
					if buttons.get(x).get_meta("active") == true:
						(buttons.get(x)).text = str(Global.Inventory[x])
					else:
						buttons.get(x).text = ""
					
			1:
				selectedbutton = buttons.get(index-4)
				for x in range(buttons.size()):
					if Global.Inventory.size() -1 >= x+4:
						buttons.get(x).set_meta("active",true)
					else:
						buttons.get(x).set_meta("active",false)
					if buttons.get(x).get_meta("active") == true:
						(buttons.get(x)).text = str(Global.Inventory[x-3])
					else:
						buttons.get(x).text = ""
		$"../MSoul".position = Vector2(selectedbutton.position.x-10,selectedbutton.position.y+9)
		print($"../MSoul".visible)
		print($"../MSoul".position)
		$page.text = "PAGE "+str(page+1)
		if Input.is_action_just_pressed("Down"):
			if index != maxindex and index != 3:
				index += 1
				AudioHandler.snd_menumove.play()
			elif index != maxindex and index == 3:
				page+=1
				index+=1
				AudioHandler.snd_menumove.play()
		elif Input.is_action_just_pressed("Up"):
			if not index == 0 and not index == 4:
				index -=1 
				AudioHandler.snd_menumove.play()
			if index == 4 and page == 1:
				page -= 1
				index -=1
				AudioHandler.snd_menumove.play()
		elif Input.is_action_just_pressed("Back"):
			canmoveindex = false
			caninteract = false
			$"../../Buttons".canmoveindex = true
			$"../MSoul".visible = false
			$"../../MSoul".visible = true
			visible = false
			$"../Text".visible = true
			$"../Text".visible_characters = 0
			$"../Text/LetterTimer".start()
		elif Input.is_action_just_pressed("Accept"):
			Global.Inventory.remove_at(index)
			#Global.Inventory.push_back(maxindex)
			print(Global.Inventory)
			visible = false
			$"../MSoul".visible = false
			$"../../BSoul".hp += 22
			AudioHandler.snd_power.play()
			canmoveindex = false
			caninteract = false
			$"../..".startbhell()
	else:
		index = 0
		page = 0
