extends Sprite2D


func _on_file_dialog_2_file_selected(path: String) -> void:
	if ".jpg" in path or ".png" in path:
		texture = ImageTexture.create_from_image(Image.load_from_file(path))
		get_parent().icon = ImageTexture.create_from_image(Image.load_from_file(path))
		scale = Vector2(128,128)/texture.get_size()
	
