extends Control

var Perfect := 0
var MiddleLeftStart := -85
var MiddleLeftEnd := -32
var MiddleRightEnd := 32
var MiddleRightStart := 85
var canattack := false
var pointerpos : float 
var missed = false
@export var dmg : int
@export var target : int
@onready var moving_pointer: AnimatedSprite2D = $TargetBar/MovingPointer

func _startpointer():
	$TargetBar/MovingPointer.visible = true
	match randi_range(0,1):
		0:
			$TargetBar/MovingPointer/PointerMove.play("MovePointer")
			
		1:
			$TargetBar/MovingPointer/PointerMove.play_backwards("MovePointer")
	await get_tree().create_timer(.1).timeout
	canattack = true


func _process(_delta: float) -> void:
	if not canattack:
		return
	if Input.is_action_just_pressed("Accept"):
		$TargetBar/MovingPointer/PointerMove.pause()
		pointerpos = moving_pointer.position.x
		$TargetBar/MovingPointer.play("default")
		canattack = false
		missed = false
		calcdmg()
		$"../../Enemies/Enemy1/Slash".visible = true
		$"../../Enemies/Enemy1/Slash".play("Knife")
		AudioHandler.snd_slash.play()
		await $"../../Enemies/Enemy1/Slash".animation_finished
		$"../../Enemies/Enemy1/Slash".visible = false
		AudioHandler.snd_damage.volume_linear = Global.MusicVol + .5
		AudioHandler.snd_damage.play()
		$"../../Enemies/Enemy1/Damage".visible = true
		$"../../Enemies/Enemy1/Damage".text = "[color=red]"+str(dmg)
		
		await AudioHandler.snd_damage.finished
		$"../../Enemies/Enemy1/Damage".visible = false
		$".".visible = false
		$"../..".startbhell()
		$TargetBar/MovingPointer/PointerMove.stop()
		$TargetBar/MovingPointer.stop()
		$TargetBar/MovingPointer.modulate = Color.WHITE
		
	await $TargetBar/MovingPointer/PointerMove.animation_finished
	canattack = false
	missed = true
	calcdmg()


func calcdmg():
	dmg = Data.atks.get(Global.PlayerLove)
	var boost : float 
	if missed:
		dmg = 0
		print("missed")
		$TargetBar/MovingPointer.visible = false
		$"../../Enemies/Enemy1/Damage".visible = true
		$"../../Enemies/Enemy1/Damage".text = "[color=white]MISS"
		await get_tree().create_timer(.5).timeout
		$"../../Enemies/Enemy1/Damage".visible = false
		$".".visible = false
		$"../..".startbhell()
		return
	
	if MiddleLeftEnd < pointerpos and pointerpos < MiddleRightEnd:
		print("PERFECT")
		$TargetBar/MovingPointer.modulate = Color.YELLOW
		boost = randf_range(2,3)
	elif MiddleLeftStart < pointerpos and pointerpos < MiddleLeftEnd or MiddleRightEnd < pointerpos and pointerpos < MiddleRightStart:
		print("decent hit")
		boost = randf_range(1.5,1.8)
	else:
		print("bad hit")
		boost = randf_range(1.2,1.3)
	
	dmg = dmg*boost/1.5
	print(dmg)
