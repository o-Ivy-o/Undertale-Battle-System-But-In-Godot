extends Control

@onready var buttons = get_children()
var index = 0
@onready var mindex = buttons.size()-1
var canindex = false
var selectedb

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if not canindex:
		return
	selectedb = buttons.get(index)
	$"../Soul".position.x = selectedb.position.x -7
	$"../Soul".position.y = selectedb.position.y +6
	if Input.is_action_just_pressed("Down"):
		if index < mindex:
			index+=1
	elif Input.is_action_just_pressed("Up"):
		if index > 0:
			index-=1
	elif Input.is_action_just_pressed("Accept"):
		AudioHandler.snd_select.play()
		$"../Menus".visible = true
		$"../Soul".visible = false
		var mens = $"../Menus".get_children()
		var tarmen = mens.get(index)
		if index == 0:
			await AudioHandler.snd_select.finished
			$"../Menus/ITEM".canindex = true
		$"../Menus".visible = true
		tarmen.visible = true
		tarmen.active = true
		if Global.Player:
			Global.Player.caninteract = false
		canindex = false
