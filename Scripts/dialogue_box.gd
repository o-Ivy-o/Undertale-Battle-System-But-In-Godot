extends Control

var showsdialogue = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	showsdialogue = false
	$".".visible = false
	$Box/Text.visible_characters = 0

func showdialogue(text):
	showsdialogue = true
	Global.Player.canmove = false
	$".".visible = true
	$Box/Text.text = "* "+text
	$Box/Text.visible_characters = 0
	$Box/Text/TypeTimer.start()

func _on_type_timer_timeout() -> void:
	if $Box/Text.visible_ratio != 1:
		$Box/Text.visible_characters += 1
		AudioHandler.snd_txtnoe.play()
	elif $Box/Text.visible_ratio == 1:
		$Box/Text/TypeTimer.stop()

func _process(delta: float) -> void:
	if $Box/Text.visible_ratio == 1 and showsdialogue:
		if Input.is_action_just_pressed("Accept"):
			Global.Player.canmove = true
			$".".visible = false
			showsdialogue = false
	if $Box/Text.visible_ratio != 1 and showsdialogue:
		if Input.is_action_just_pressed("Back"):
			$Box/Text.visible_characters = -1
