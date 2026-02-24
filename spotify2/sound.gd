extends AudioStreamPlayer2D
signal updateSong(image)

var playlist = []
var queue = []
var progress: float = 0.0
func _ready() -> void:
	playlist = []
func _on_skip_pressed() -> void:
	print(stream.get_length())
	seek(stream.get_length()-0.1)


func _on_play() -> void:
	if Save.playlists[Save.selectedPlaylist][1] != []:
		if queue == []:
			queue = Save.playlists[Save.selectedPlaylist][1].duplicate(false)
		if stream == null:
			print(queue[0].path)
			stream = queue[0].path
		play(progress)
		emit_signal("updateSong",queue[0].icon)


func _on_finished() -> void:
	print("ping")
	progress = 0
	if len(queue) > 1:
		queue.pop_front()
		stream = queue[0].path
	else:
		if Save.playlists[Save.selectedPlaylist][1] != []:
			print(queue,playlist)
			queue = Save.playlists[Save.selectedPlaylist][1].duplicate(false)
			stream = queue[0].path
	_on_play()
	emit_signal("updateSong",queue[0].icon)

func play_specific_song(song):
	stream = song.path
	if queue == []:
		queue = Save.playlists[Save.selectedPlaylist][1].duplicate(false)
	play()
	emit_signal("updateSong",song.icon)

func stop_song():
	progress = get_playback_position()
	stop()
	


func _on_h_slider_drag_ended(value_changed: bool) -> void:
	if value_changed:
		volume_linear = $"../TextureRect/HSlider".value/Save.settings["superMode"]
