extends Node2D
var songname:String
var artistname:String
var song:Resource
var id:int
var icon:Resource = load("res//icon.svg")
signal done

func _on_create_pressed() -> void:
	Save.songs.append(Song.new(song,$Title.text,$Artist.text,icon,len(Save.songs)))
	print(Save.playlists)
	Save.playlists[Save.selectedPlaylist][1].append(Save.songs[len(Save.songs) - 1])
	done.connect(Callable($"..".on_song_made))
	emit_signal("done")
	for i in Save.songs:
		print(i.songid)
	queue_free()
