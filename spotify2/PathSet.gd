extends Button


func _on_file_dialog_file_selected(path: String) -> void:
	if ".mp3" in path:
		$"../AudioStreamPlayer2D".stream = AudioStreamMP3.load_from_file(path)
		$"../AudioStreamPlayer2D".play()
		get_parent().song = AudioStreamMP3.load_from_file(path)
	if ".wav" in path:
		$"../AudioStreamPlayer2D".stream = AudioStreamWAV.load_from_file(path)
		$"../AudioStreamPlayer2D".play()
		get_parent().song = AudioStreamWAV.load_from_file(path)
