extends Node

var enemies : Array = [Data.enemys["vegetoid"],Data.enemys["vegetoid"],Data.enemys["vegetoid"],] #up to 3
var canflee = false
var battlemessagetyping : bool = false
var inbhell : bool = false


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	battlemessag("[color=red]Another Enemy. You know what to do.")
	for i in $Bullets.get_children():
		i.visible = false
	await get_tree().create_timer(.1).timeout
	AudioHandler.selectedBattleTheme.play()
	init()

func init():
	pass

func startbhell():
	inbhell = true
	$MSoul.hide()
	$Buttons.canmoveindex = false
	$BSoul.soulmode = 0
	for i in $Bullets.get_children():
		i.canhurt = true
	$BHellBox/BulletHellAnimationPlayer.play("Start")
	await $BHellBox/BulletHellAnimationPlayer.animation_finished
	$BHellBox/PatternAnimations.play("Pattern1")
	$BSoul.canmove = true
	await $BHellBox/PatternAnimations.animation_finished
	endbhell()

func endbhell():
	inbhell = false
	for i in $Bullets.get_children():
		i.visible = false
	$BHellBox/BulletHellAnimationPlayer.play("End")
	$BSoul.canmove = false
	await  $BHellBox/BulletHellAnimationPlayer.animation_finished
	$MSoul.show()
	$Buttons.canmoveindex = true
	battlemessag(Data.acts["Check"]["text"])


func battlemessag(text):
	battlemessagetyping = true
	var label = $BHellBox/Text
	
	label.visible = true
	label.text = "* "+text
	label.visible_characters = 0 
	$BHellBox/Text/LetterTimer.start()

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("Back") and battlemessagetyping and !inbhell:
		$BHellBox/Text/LetterTimer.stop()
		$BHellBox/Text.visible_characters = $BHellBox/Text.get_total_character_count()
		battlemessagetyping = false
	elif Input.is_action_just_pressed("Accept") and battlemessagetyping and !inbhell:
		$BHellBox/Text/LetterTimer.stop()
		$BHellBox/Text.visible_characters = $BHellBox/Text.get_total_character_count()
		battlemessagetyping = false

func _on_letter_timer_timeout() -> void:
	var maxcharacters = $BHellBox/Text.get_total_character_count()
	
	if $BHellBox/Text.visible_characters < maxcharacters:
		battlemessagetyping = true
		$BHellBox/Text.visible_characters += 1
		AudioHandler.snd_txt_1.play()

func endbattle():
	get_tree().change_scene_to_file("res://Scenes/Main Menu.tscn")
	AudioHandler.selectedBattleTheme.stop()
