extends Control

var Perfect := 0
var MiddleLeftStart := -85
var MiddleLeftEnd := 0
var MiddleRightEnd := 0
var MiddleRightStart := 85
var canattack := false
var pointerpos : int 
var missed = false
var enechil 
var tarmxhp: float = 30
var tarhp: float = 30
var tarshownhp: float = 30
var timeout : int = 0
@export var dmg : int
@export var target : int
@onready var moving_pointer: AnimatedSprite2D = $TargetBar/MovingPointer
@onready var Enemies : Array = $"../../Enemies".get_children()

func _startpointer():
	$TargetBar/MovingPointer.visible = true
	match randi_range(0,1):
		0:
			$TargetBar/MovingPointer/PointerMove.speed_scale = randf_range(1.75,1.25)
			$TargetBar/MovingPointer/PointerMove.play("MovePointer")
			print($TargetBar/MovingPointer/PointerMove.speed_scale)
			
		1:
			$TargetBar/MovingPointer/PointerMove.speed_scale = randf_range(1.75,1.25)
			$TargetBar/MovingPointer/PointerMove.play_backwards("MovePointer")
			print($TargetBar/MovingPointer/PointerMove.speed_scale)
	await get_tree().create_timer(.1).timeout
	canattack = true


func _process(_delta: float) -> void:
	enechil = Enemies.get(target).get_children()
	if not canattack:
		return
	if Input.is_action_just_pressed("Accept"):
		print(enechil.get(0))
		print(enechil.get(1))
		$TargetBar/MovingPointer/PointerMove.pause()
		pointerpos = moving_pointer.position.x
		$TargetBar/MovingPointer.play("default")
		canattack = false
		missed = false
		calcdmg()
		enechil.get(0).visible = true
		enechil.get(0).play("Knife")
		AudioHandler.snd_slash.play()
		await enechil.get(0).animation_finished
		enechil.get(0).visible = false
		AudioHandler.snd_damage.volume_linear = Global.MusicVol + .5
		AudioHandler.snd_damage.play()
		enechil.get(2).visible = true
		$"../../Timer".start()
		enechil.get(2).max_value = tarmxhp
		enechil.get(2).value = tarshownhp
		tarhp -= dmg
		enechil.get(1).visible = true
		enechil.get(1).text = "[wave amp=8][color=red]"+str(dmg)
		
	await $TargetBar/MovingPointer/PointerMove.animation_finished
	canattack = false
	missed = true
	calcdmg()


func calcdmg():
	print(pointerpos)
	dmg = Data.atks.get(Global.PlayerLove)
	var boost : float 
	if missed:
		enechil = Enemies.get(target).get_children()
		dmg = 0
		print("missed")
		$TargetBar/MovingPointer.visible = false
		enechil.get(1).visible = true
		enechil.get(1).text = "[wave amp=8][color=white]MISS"
		await get_tree().create_timer(.5).timeout
		enechil.get(1).visible = false
		$".".visible = false
		$"../..".startbhell()
		return
	
	if pointerpos == 0:
		print("PERFECT")
		$TargetBar/MovingPointer.modulate = Color.YELLOW
		boost = randf_range(1.8,2.2)
	elif MiddleLeftStart < pointerpos and pointerpos < MiddleLeftEnd or MiddleRightEnd < pointerpos and pointerpos < MiddleRightStart:
		print("decent hit")
		boost = randf_range(1.3,1.7)
	else:
		print("bad hit")
		boost = randf_range(0.8,1.2)
	
	dmg = round((dmg-4+randi_range(0,2)) * boost * 2)
	print(dmg)


func _on_timer_timeout() -> void:
	enechil = Enemies.get(target).get_children()
	if tarshownhp != tarhp and timeout < 20:
		timeout+=1
		tarshownhp = round(lerp(tarshownhp,tarhp,.1))
		print(tarshownhp)
		enechil.get(2).value = tarshownhp
	else:
		timeout = 0
		tarshownhp = tarhp
		enechil.get(2).value = tarshownhp
		$"../../Timer".stop()
		await get_tree().create_timer(.2).timeout
		enechil.get(1).visible = false
		enechil.get(2).visible = false
		$".".visible = false
		$"../..".startbhell()
		$TargetBar/MovingPointer/PointerMove.stop()
		$TargetBar/MovingPointer.stop()
		$TargetBar/MovingPointer.modulate = Color.WHITE
		
