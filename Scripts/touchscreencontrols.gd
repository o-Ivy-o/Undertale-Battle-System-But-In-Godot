extends CanvasLayer


func _on_joy_pressed() -> void:
	if $VirtualJoystick.visible == false:
		$VirtualJoystick.visible = true
		$Left.visible = false
		$Down.visible = false
		$Right.visible = false
		$Up.visible = false
	else:
		$VirtualJoystick.visible = false
		$Left.visible = true
		$Down.visible = true
		$Right.visible = true
		$Up.visible = true
