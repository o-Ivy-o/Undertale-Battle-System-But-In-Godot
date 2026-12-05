extends Control

var showsdialogue = false
var typequeue : Array
var textqueue: Array
var choicequeue: Array
var page = 0
var maxpage: int
var ischoice: bool
var choiceindex = 0
var index = 0
var canmoveindex : bool = false
var skipnextpage : bool = false


func test():
	typequeue = [0,1,0,0] #0 is text 1 is question
	textqueue = ["Hello!","How are you?","Thats Nice","That sucks."]
	choicequeue = ["Good","Bad"] #index 0 and 1 and so on are ALWAYS for 1 page 
	print(typequeue,textqueue,choicequeue)
	showdialogue(typequeue,textqueue,choicequeue)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	showsdialogue = false
	$".".visible = false
	$Box/Text.visible_characters = 0

func showdialogue(type: Array,text: Array,choice:Array):
	showsdialogue = true
	if Global.Player:
		Global.Player.canmove = false
	typequeue = type #stores what the type of the current page is is it text or is it a question?
	textqueue = text #stores the text that will be displayer on each page
	choicequeue = choice #first choice redirects index by 1 and second by 2
	maxpage = typequeue.size() -1
	print(maxpage)
	$Box/Text.text = "* "+textqueue.get(0)
	if typequeue.get(0) == 1:
		ischoice = true
	visible = true
	$Box/Text/TypeTimer.start()

func _on_type_timer_timeout() -> void:
	print($Box/Text.get_character_line(9))
	if $Box/Text.visible_ratio != 1:
		$Box/Text.visible_characters += 1
		AudioHandler.snd_txt_1.pitch_scale = randi_range(0.90,1.10)
		AudioHandler.snd_txt_1.play()
	else:
		$Box/Text/TypeTimer.stop()

func _process(delta: float) -> void:
	match index:
		0:
			$Box/Text/Soul.position.x = $Box/Text/Choice1.position.x -5
			$Box/Text/Choice1.modulate = Color.YELLOW
			$Box/Text/Choice2.modulate = Color.WHITE
		1:
			$Box/Text/Soul.position.x = $Box/Text/Choice2.position.x -5
			$Box/Text/Choice1.modulate = Color.WHITE
			$Box/Text/Choice2.modulate = Color.YELLOW
	
	if $Box/Text.visible_ratio == 1 and showsdialogue:
		if Input.is_action_just_pressed("Accept"):
			if skipnextpage == true:
				page+=1
				skipnextpage = false
			if page == maxpage and not ischoice:
				visible = false
				if Global.Player:
					Global.Player.canmove = true
				showsdialogue = false
				$Box/Text.visible_characters = 0
				$Box/Text.visible_ratio = 0
				page = 0
				choiceindex = 0
			elif page != maxpage and not ischoice:
				$Box/Text.visible_characters = 0
				$Box/Text.visible_ratio = 0
				page += 1
				$Box/Text.text = "* "+textqueue.get(page)
				if typequeue.get(page) == 1:
					ischoice = true
				else:
					ischoice = false
					$Box/Text/Choice1.visible = false
					$Box/Text/Choice2.visible = false
					$Box/Text/Soul.visible = false
					index = 0
				$Box/Text/TypeTimer.start()
			elif ischoice and page!=maxpage and canmoveindex:
				choiceindex+=2
				match index:
					0:
						$Box/Text.visible_characters = 0
						page+=1
						$Box/Text.text = "* "+textqueue.get(page)
						if typequeue.get(page) == 1:
							ischoice = true
						else:
							ischoice = false
							$Box/Text/Choice1.visible = false
							$Box/Text/Choice2.visible = false
							$Box/Text/Soul.visible = false
							index = 0
						$Box/Text/TypeTimer.start()
						skipnextpage = true
						canmoveindex = false
					1:
						$Box/Text.visible_characters = 0
						page+=2
						$Box/Text.text = "* "+textqueue.get(page)
						if typequeue.get(page) == 1:
							ischoice = true
						else:
							ischoice = false
							$Box/Text/Choice1.visible = false
							$Box/Text/Choice2.visible = false
							$Box/Text/Soul.visible = false
							index = 0
						$Box/Text/TypeTimer.start()
						canmoveindex = false

	if $Box/Text.visible_ratio != 1 and showsdialogue:
		if Input.is_action_just_pressed("Back"):
			$Box/Text.visible_characters = -1
	if ischoice and $Box/Text.visible_ratio == 1:
		$Box/Text/Choice1.visible = true
		$Box/Text/Choice1.text = choicequeue.get(choiceindex)
		$Box/Text/Choice2.visible = true
		$Box/Text/Choice2.text = choicequeue.get(choiceindex+1)
		$Box/Text/Soul.visible = true
		canmoveindex = true
	else:
		canmoveindex = false
	
	
	if Input.is_action_just_pressed("Left"):
		if canmoveindex and index != 0:
			index -=1
	elif Input.is_action_just_pressed("Right"):
		if canmoveindex and index != 1:
			index +=1
