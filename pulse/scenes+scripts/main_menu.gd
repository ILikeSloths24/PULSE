extends Control

@onready var import_button: Button = $UI/importbutton
@onready var play_button: Button = $UI/playbutton
@onready var song_name: Label = $"UI/song name"
@onready var file_dialog: FileDialog = $FileDialog
@onready var analysis_player: AudioStreamPlayer = $AnalysisPlayer

func _ready() -> void:
	import_button.pressed.connect(_on_import_pressed)
	play_button.pressed.connect(_on_play_pressed)
	file_dialog.file_selected.connect(_on_file_selected)

func _on_import_pressed() -> void:
	file_dialog.popup_centered()

func _on_file_selected(path: String) -> void:
	if SongManager.load_song(path):
		song_name.text = path.get_file()
		analysis_player.stream = SongManager.selected_song
		analysis_player.play()
	else:
		song_name.text = "Failed to load song"

func _on_play_pressed() -> void:
	if SongManager.selected_song == null:
		song_name.text = "Import a song first"
		return

	get_tree().change_scene_to_file("res://scenes+scripts/main.tscn")
