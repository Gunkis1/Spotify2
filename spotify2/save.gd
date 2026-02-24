extends Node
var songs = []
var playlists = {
	1:["Name",[]]
}
var selectedPlaylist = 1
var settings = {
	"superMode":50
}
func save():
	return({"songs":songs,"playlists":playlists,"settings":settings})
