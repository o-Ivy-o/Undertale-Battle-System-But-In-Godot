extends CharacterBody2D

const movespeed = 75
@export var canmove = true
@export var caninteract = true

func _ready() -> void:
	Global.Player = self
	$InteractZone/CollisionShape2D.disabled = true

func _physics_process(delta: float) -> void:
	if canmove and caninteract:
		if Input.is_action_just_pressed("Accept"):
			$InteractZone/CollisionShape2D.disabled = false
			get_tree().create_timer(.1).timeout.connect(_ready)
	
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
	
	match $AnimatedSprite2D.animation:
		"up":
			$InteractZone/CollisionShape2D.position = Vector2(0,0)
			$InteractZone/CollisionShape2D.rotation_degrees = 0
		"down":
			$InteractZone/CollisionShape2D.position = Vector2(0,25)
			$InteractZone/CollisionShape2D.rotation_degrees = 0
		"left":
			$InteractZone/CollisionShape2D.position = Vector2(-16,7)
			$InteractZone/CollisionShape2D.rotation_degrees = -90
		"right":
			$InteractZone/CollisionShape2D.position = Vector2(15,7)
			$InteractZone/CollisionShape2D.rotation_degrees = 90

func _process(delta: float) -> void:
	if not caninteract:
		return
	if Input.is_action_just_pressed("ConfirmName"):
		if StatusMenu.visible == false:
			StatusMenu.visible = true
			StatusMenu.enablemoving()
			canmove = false
		elif StatusMenu.visible == true:
			StatusMenu.visible = false
			canmove = true
			StatusMenu.disablemoveing()
