extends Button




func _on_toggled(toggled_on: bool) -> void:
	print("hello")
	if toggled_on:
		$HSlider.size.x = 1
		$HSlider.set_visible(true)
		for i in range(15):
			$HSlider.size.x += i+1
			await get_tree().create_timer(0.01).timeout
	if not toggled_on:
		$HSlider.set_visible(false)
		$HSlider.size.x = 1
