extends RichTextLabel
func _process(delta: float) -> void:
	text = str($"../Sound".queue) + "\n"+str($"../Sound".playlist)
