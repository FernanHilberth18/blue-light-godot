extends Node

@onready var music_player = $AudioStreamPlayer

var volume := -10.0 # decibeles por defecto

func _ready():
	if not music_player.playing:
		load_settings()
		music_player.play()


func set_volume_db(db):
	volume = db
	music_player.volume_db = db
	save_settings()

func save_settings():
	var config = ConfigFile.new()
	config.set_value("audio", "volume_db", volume)
	config.save("user://settings.cfg")

func load_settings():
	var config = ConfigFile.new()
	if config.load("user://settings.cfg") == OK:
		volume = config.get_value("audio", "volume_db", -10)
		music_player.volume_db = volume

func change_music(path_to_audio: String):
	var new_stream = load(path_to_audio)
	if new_stream is AudioStream:
		if music_player.stream != new_stream or not music_player.playing:
			music_player.stop()
			music_player.stream = new_stream
			music_player.volume_db = volume
			music_player.play()

func stop_music():
	music_player.stop()
