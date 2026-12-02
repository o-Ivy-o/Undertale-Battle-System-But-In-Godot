extends Area2D

@export var text : String

func _on_area_entered(area: Area2D) -> void:
	print("enter")
	if area.has_meta("interact"):
		DialogueBox.showdialogue(text)
