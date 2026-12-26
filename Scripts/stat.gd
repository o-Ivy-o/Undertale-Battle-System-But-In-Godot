extends NinePatchRect

var active = false

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if not active:
		return
	$Name.text = '"'+Global.PlayerName+'"'
	$love.text = "LV "+str(Global.PlayerLove)
	$hp.text = "HP "+str(Data.maxhp.get(Global.PlayerLove))+" / "+str(Data.maxhp.get(Global.PlayerLove))
	$at.text = "AT "+str(Data.atks.get(Global.PlayerLove)-10)+"(0)"
	$df.text = "DF "+str(Data.defs.get(Global.PlayerLove)-10)+"(0)"
	$exp.text = "EXP: "+str(Data.neededxp.get(Global.PlayerLove-1))
	$next.text = "NEXT: "+str(Data.neededxp.get(Global.PlayerLove))
	$gold.text = "GOLD: "+str(Global.PlayerGold)
	$wpn.text = "WEAPON: Stick"
	$armr.text = "ARMOR: None"
	if Input.is_action_just_pressed("Back"):
		$"../../Soul".visible = true
		$"../../Buttons".canindex = true
		$".".visible = false
		if Global.Player:
			Global.Player.caninteract = true
