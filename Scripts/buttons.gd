extends Control

var buttonindex = 0
@onready var buttons : Array = get_children()
@onready var maxbuttonindex = buttons.size()-1
@export var canmoveindex = true

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	for i in buttons:
		i.frame = 0
	
	if canmoveindex:
		var selectedbutton = buttons.get(buttonindex)
		selectedbutton.frame = 1
		$"../MSoul".position = Vector2(selectedbutton.position.x-20,selectedbutton.position.y)
		
		if Input.is_action_just_pressed("Right"):
			if buttonindex < maxbuttonindex:
				buttonindex += 1
				AudioHandler.snd_menumove.play()
			else:
				buttonindex = 0
				AudioHandler.snd_menumove.play()
		elif Input.is_action_just_pressed("Left"):
			if buttonindex > 0:
				buttonindex -= 1
				AudioHandler.snd_menumove.play()
			else:
				buttonindex = maxbuttonindex
				AudioHandler.snd_menumove.play()
				
		if Input.is_action_just_pressed("Accept"):
			get_tree().create_timer(.1).timeout.connect(switch)

func switch():
	match buttonindex:
				0:
					AudioHandler.snd_select.play()
					canmoveindex = false
					$"../BHellBox/FightSelectionMenu".visible = true
					$"../BHellBox/Text".visible = false
					$"../MSoul".visible = false
					$"../BHellBox/FightSelectionMenu".canmoveindex = true
					$"../BHellBox/MSoul".visible = true
				1:
					AudioHandler.snd_select.play()
					canmoveindex = false
					$"../BHellBox/ActSelectionMenu".visible = true
					$"../BHellBox/Text".visible = false
					$"../MSoul".visible = false
					$"../BHellBox/ActSelectionMenu".canmoveindex = true
					$"../BHellBox/MSoul".visible = true
				2:
					AudioHandler.snd_select.play()
					if Global.Inventory.size() > 0:
						canmoveindex = false
						$"../BHellBox/ItemSelectionMenu".visible = true
						$"../BHellBox/Text".visible = false
						$"../MSoul".visible = false
						$"../BHellBox/ItemSelectionMenu".canmoveindex = true
						$"../BHellBox/MSoul".visible = true
				3:
					AudioHandler.snd_select.play()
					canmoveindex = false
					$"../BHellBox/MercySelectionMenu".visible = true
					$"../BHellBox/Text".visible = false
					$"../MSoul".visible = false
					$"../BHellBox/MercySelectionMenu".canmoveindex = true
					$"../BHellBox/MSoul".visible = true
