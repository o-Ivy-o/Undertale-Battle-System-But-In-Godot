extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	visible = false


func _process(delta: float) -> void:
	if not visible:
		return
	$Status/Name.text = Global.PlayerName
	$Status/Love.text = "LV "+str(Global.PlayerLove)
	$Status/Hp.text = "HP "+str(Data.maxhp.get(Global.PlayerLove))+"/"+str(Data.maxhp.get(Global.PlayerLove))

func enablemoving():
	$Selection/Buttons.canindex = true

func disablemoveing():
	$Selection/Buttons.canindex = false
