extends TextureRect
signal constructed
func _ready() -> void:
	
	texture = Save.songs[get_parent().get_meta("SongID")].icon
	$"VBoxContainer/Title".text = Save.songs[get_parent().get_meta("SongID")].title
	$"VBoxContainer/Artist".text = Save.songs[get_parent().get_meta("SongID")].artist
	$"VBoxContainer/Length".text = str(round(Save.songs[get_parent().get_meta("SongID")].path.get_length())) + 's'
	scale = Vector2(100,100)/texture.get_size()
	emit_signal("constructed")
func _on_song_template_constructed() -> void:
		scale = Vector2(100,100)/texture.get_size()
