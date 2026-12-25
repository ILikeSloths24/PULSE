extends Node

var selected_song: AudioStream
var selected_path: String = ""

func load_song(path: String) -> bool:
	var extension = path.get_extension().to_lower()

	match extension:
		"mp3":
			selected_song = AudioStreamMP3.load_from_file(path)
		"wav":
			selected_song = AudioStreamWAV.load_from_file(path)
		"ogg":
			selected_song = AudioStreamOggVorbis.load_from_file(path)
		_:
			push_error("Unsupported audio format")
			return false

	if selected_song == null:
		push_error("Failed to load song")
		return false

	selected_path = path
	return true
