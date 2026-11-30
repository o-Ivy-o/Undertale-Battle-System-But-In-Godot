extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$".".visible = false
	$Box/Text.visible_characters = 0

func showdialogue(text):
	Global.Player.canmove = false
	$".".visible = true
	$Box/Text.text = "* "+text
	$Box/Text.visible_characters = 0
	$Box/Text/TypeTimer.start()

func _on_type_timer_timeout() -> void:
	if $Box/Text.visible_ratio != 1:
		$Box/Text.visible_characters += 1
		AudioHandler.snd_txtnoe.play()

func _process(delta: float) -> void:
	if $Box/Text.visible_ratio == 1:
		if Input.is_action_just_pressed("Accept"):
			Global.Player.canmove = true
			$".".visible = false
