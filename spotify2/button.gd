extends Button
@onready var sound: AudioStreamPlayer2D = $"../Sound"
func _ready() -> void:
	print($"../../../../Sound".name)
	pressed.connect(Callable($"../../../../Sound".play_specific_song).bind(Save.songs[(get_parent().get_meta("SongID"))]))
