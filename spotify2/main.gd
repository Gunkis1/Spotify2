extends Node2D
var making = false
var ihn = preload("res://SongGUI.tscn")
var thing
signal done
#this is a comment made for testing the github repo and my laptop lol
func loader():
	var file = FileAccess.open("user://savefile.save", FileAccess.READ)
	var output = file.get_var(true)
	if file and output != null:
		for i in output["songs"]:
			Save.songs.append(Song.new(i[0],i[1],i[2],i[3],i[4]))
		
		for i in output["playlists"]:
			Save.playlists[i][0] = []
			Save.playlists[i][1] = []
			
			for j in output["playlists"][i][1]:
				Save.playlists[i][1].append(Song.new(j[0],j[1],j[2],j[3],j[4]))
		file.close()
		emit_signal("done")
	else:
		print("Error loading game data.")
		return null
func _on_add_song_pressed() -> void:
	if not making:
		thing = preload("res://song_add_dialog.tscn").instantiate()
		add_child(thing)
		making = true
	else:
		thing.free()
		making = false
func on_song_made():
	making = false

func loadsongs():
		for i in $ScrollContainer/VBoxContainer.get_children():
			i.queue_free()
			
		for i in Save.playlists[Save.selectedPlaylist][1]:
			var website = ihn.instantiate()
			print(i)
			website.set_meta("SongID",i.songid)
			$ScrollContainer/VBoxContainer.add_child(website)
func song_to_list(i):
			var songdat = []
			songdat.append(i.path)
			songdat.append(i.title)
			songdat.append(i.artist)
			songdat.append(i.icon)
			songdat.append(i.songid)
			return(songdat)
func save():
	var save = {"songs":[],"playlists":{1:["Name",[]]},"settings":Save.settings}
	var listizeSongs = []
	for i in Save.songs:
		listizeSongs.append(song_to_list(i))
	save["songs"] = listizeSongs
	save["playlists"] = {}
	for i in Save.playlists:
		save["playlists"][i] = ["Name",[]]
		for j in Save.playlists[i][1]:
			save["playlists"][i][1].append(song_to_list(j))
			pass
	var file = FileAccess.open("user://savefile.save", FileAccess.READ)
	if not FileAccess.file_exists("user://savefile.save"):
		FileAccess.create_temp(0,"savefile","save",true)
		var save_file = FileAccess.open("user://savefile.save", FileAccess.WRITE)
		save_file.store_var(save,true)
	else:
		var save_file = FileAccess.open("user://savefile.save", FileAccess.WRITE)
		save_file.store_var(save,true)
		save_file = FileAccess.open("user://savefile.save", FileAccess.READ)
		save_file.close()
