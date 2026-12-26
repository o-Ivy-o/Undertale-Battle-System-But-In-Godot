extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	visible = false


func _process(delta: float) -> void:
	if Input.is_action_just_pressed("Menu"):
		match visible:
			false:
				visible = true
				$Selection/Buttons.canindex = true
				$Selection/Buttons.index = 0
				if Global.Player:
					Global.Player.canmove = false
			true:
				if $Selection/Buttons.canindex:
					for i in $Selection/Menus.get_children():
						$Selection/Menus.visible = false
						i.visible = false
						i.active = false
					visible = false
					$Selection/Buttons.canindex = false
					if Global.Player:
						Global.Player.canmove = true
				
	$Status/Name.text = Global.PlayerName
	$Status/Love.text = "LV "+str(Global.PlayerLove)
	$Status/gold.text = "G   "+str(Global.PlayerGold)
	$Status/Hp.text = "HP "+str(Data.maxhp.get(Global.PlayerLove))+"/"+str(Data.maxhp.get(Global.PlayerLove))
	if Input.is_action_just_pressed("Back") and visible and $Selection/Buttons.canindex:
		for i in $Selection/Menus.get_children():
			$Selection/Menus.visible = false
			i.visible = false
			i.active = false
		visible = false
		$Selection/Buttons.canindex = false
		if Global.Player:
			Global.Player.canmove = true
