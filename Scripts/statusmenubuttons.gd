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
		match index:
			1:
				$"../Menus/STAT".visible = true
				canindex = false
				Global.Player.caninteract = false
				$"../Menus/STAT".active = true
	elif Input.is_action_just_pressed("Back"):
		$"../..".visible = false
		if Global.Player:
			Global.Player.canmove = true
		canindex = false
		
