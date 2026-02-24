extends VBoxContainer
	

func _on_constructor_constructed() -> void:
	scale = get_parent().texture.get_size()/Vector2(128,128)
	global_position.x = $"..".global_position.x + 125
