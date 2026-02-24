class_name Song extends Node
var path: Resource
var title: String
var artist: String
var icon: ImageTexture
var songid: int
func _init(puser,tuser,auser,iuser,checkid):
	path = puser
	title = tuser
	artist = auser
	icon = iuser
	songid = checkid
