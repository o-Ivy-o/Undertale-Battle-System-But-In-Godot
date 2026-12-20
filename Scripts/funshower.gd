extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if OS.is_debug_build():
		$RichTextLabel.visible = true
	else:
		$RichTextLabel.visible = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$"RichTextLabel".text = "[wave amp=45][pulse]Fun: "+str(Global.Fun)
