extends Control

var Perfect := 0
var MiddleLeftStart := -86
var MiddleEnd := 0
var MiddleRightStart := 86
var canattack := false
var pointerpos := 0 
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
		canattack = false
		calcdmg()
		

func calcdmg():
	var multiplier: float
	
	if pointerpos < MiddleEnd and pointerpos < MiddleLeftStart:
		multiplier = randf_range(1.5,1.7)
		print(multiplier)
	elif pointerpos > MiddleEnd and pointerpos < MiddleRightStart:
		multiplier = randf_range(1.5,1.7)
		print(multiplier)
		
