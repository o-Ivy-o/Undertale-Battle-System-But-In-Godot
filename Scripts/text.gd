extends Area2D

@export var type : Array[int]
@export var text : Array[String]
@export var choice: Array[String]

func _on_area_entered(area: Area2D) -> void:
	print("enter")
	if area.has_meta("interact"):
		DialogueBox.showdialogue(type,text,choice)
