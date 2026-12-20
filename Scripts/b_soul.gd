extends CharacterBody2D

@export var hp = Data.maxhp.get(Global.PlayerLove)
var Soulspeed = 60
var invincible = false
@export var soulmode : int    #0 = red #1 = blue
@export var canmove : bool = false
var HPmod


func _process(delta: float) -> void:
	if hp > Data.maxhp.get(Global.PlayerLove):
		hp = Data.maxhp.get(Global.PlayerLove)
	match soulmode:
		0: #red
			$Soul.animation = "Red"
			var dir = Input.get_vector("Left","Right","Up","Down",)
			match Input.is_action_pressed("Back"):
				false:
					Soulspeed = 60
				true:
					Soulspeed = 30
			if dir and canmove:
				velocity = dir*Soulspeed
			else:
				velocity = Vector2(0,0)
		1: #blue
			var dir = Input.get_axis("Left","Right")
			$Soul.animation = "Blue"
			if not is_on_floor():
				velocity.y += 150 * delta
			if Input.is_action_just_pressed("Up") and is_on_floor() and canmove:
				velocity.y = -50
			if dir and canmove:
				velocity.x = dir*Soulspeed
			else:
				velocity.x = 0
	move_and_slide()
	if hp <= 0:
			AudioHandler.selectedBattleTheme.stop()
			get_tree().change_scene_to_file("res://Scenes/game_over.tscn")

func _on_test_bullet_hit(body,b) -> void:
	if body == self and invincible != true:
		if hp <= 20:
			HPmod = 0
		if 20 < hp and hp < 30:
			HPmod = 1
		if 30 <= hp and hp < 40:
			HPmod = 2
		if 40 <= hp and hp < 50:
			HPmod = 3
		if 50 <= hp and hp < 60:
			HPmod = 4
		if 60 <= hp and hp < 70:
			HPmod = 5
		if 70 <= hp and hp < 80:
			HPmod = 6
		if 80 <= hp and hp < 90:
			HPmod = 7
		if 90 <= hp:
			HPmod = 8
		
		AudioHandler.snd_hurt_1.play()
		invincible = true
		hp -= round(4 + HPmod - (Data.defs.get(Global.PlayerLove)/5))
		$InvincTimer.start()
		$Soul.play()
		#print("hit")
		b.visible = false
		b.canhurt = false
	elif body == self and invincible == true:
		b.visible = false
		b.canhurt = false


func _on_invinc_timer_timeout() -> void:
	#print("invincover")
	invincible = false
	$Soul.stop()
	$InvincTimer.stop()
