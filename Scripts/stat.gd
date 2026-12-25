extends NinePatchRect

var active = false

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if not active:
		return
	$Name.text = '"'+Global.PlayerName+'"'
	$love.text = "LV "+str(Global.PlayerLove)
	$hp.text = "HP "+str(Data.maxhp.get(Global.PlayerLove))+" / "+str(Data.maxhp.get(Global.PlayerLove))
	$at.text = "AT "+str(Data.atks.get(Global.PlayerLove))+"(0)"
	$df.text = "DF "+str(Data.defs.get(Global.PlayerLove))+"(0)"
	if Input.is_action_just_pressed("Back"):
		$"../../Buttons".canindex = true
		$".".visible = false
		if Global.Player:
			Global.Player.caninteract = true
