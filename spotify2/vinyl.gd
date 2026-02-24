extends Sprite2D
func _process(delta: float) -> void:
	if $"../Sound".playing:
		rotate(0.01)


func _on_sound_update_song(image: Variant) -> void:
	$Picture.scale = Vector2(128,128)/image.get_size()
	$Picture.texture = image
	$Picture.z_index = -1
