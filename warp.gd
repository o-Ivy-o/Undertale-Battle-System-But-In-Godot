extends Area2D

@export var destination: PackedScene




func _on_body_entered(body: Node2D) -> void:
	if body == Global.Player:
		get_tree().change_scene_to_packed(destination)
		AudioHandler.man.stop()
