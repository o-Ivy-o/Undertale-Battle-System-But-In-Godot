extends CharacterBody2D

const movespeed = 75
@export var canmove = true

func _ready() -> void:
	Global.Player = self

func _physics_process(delta: float) -> void:
	if canmove:
		if Input.is_action_pressed("Down"):
			velocity.y = 60
		if Input.is_action_pressed("Up"):
			velocity.y = -60
		if Input.is_action_pressed("Left"):
			velocity.x = -60
		if Input.is_action_pressed("Right"):
			velocity.x = 60
			
		move_and_slide()
		
		if velocity.y > 0 or Input.is_action_pressed("Down") and not Input.is_action_pressed("Up"):
			$AnimatedSprite2D.play("down")
		elif velocity.y < 0 or Input.is_action_pressed("Up") and not Input.is_action_pressed("Down"):
			$AnimatedSprite2D.play("up")
		elif velocity.x > 0 or Input.is_action_pressed("Right"):
			$AnimatedSprite2D.play("right")
		elif velocity.x < 0 or Input.is_action_pressed("Left"):
			$AnimatedSprite2D.play("left")
		elif velocity.y == 0 and velocity.x == 0:
			$AnimatedSprite2D.stop()
	else:
		$AnimatedSprite2D.stop()
		
	if Input.is_action_just_released("Down"):
			velocity.y = 0
	if Input.is_action_just_released("Up"):
				velocity.y = 0
	if Input.is_action_just_released("Left"):
			velocity.x = 0
	if Input.is_action_just_released("Right"):
			velocity.x = 0
