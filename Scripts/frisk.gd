extends CharacterBody2D

const movespeed = 60


func _physics_process(delta: float) -> void:
	var dir = Input.get_vector("Left","Right","Up","Down")
	
	if dir:
		velocity = dir * movespeed
	else:
		velocity = Vector2(0,0)
		
	move_and_slide()
	
	
	if velocity.y > 0:
		$AnimatedSprite2D.play("down")
	elif velocity.y < 0:
		$AnimatedSprite2D.play("up")
	elif velocity.x > 0:
		$AnimatedSprite2D.play("right")
	elif velocity.x < 0:
		$AnimatedSprite2D.play("left")
	elif velocity.y == 0 and velocity.x == 0:
		$AnimatedSprite2D.stop()
