extends RigidBody2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	match Global.Season:
		0:
			visible = false
		1:
			visible = true
			$Snowflake.visible = false
			$Leaf.visible = true
			var rand = randi_range(0,2)
			match rand:
				0:
					$Leaf.modulate = Color.ORANGE_RED
				1:
					$Leaf.modulate = Color.SEA_GREEN
				2:
					$Leaf.modulate = Color.DARK_RED
			
		2: 
			visible = true
			$Snowflake.visible = true
			$Leaf.visible = false
			
