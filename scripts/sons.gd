extends Node

const EXTENSIONS := ["wav", "ogg", "mp3"]


func play(sound_name: String) -> void:
	for extension in EXTENSIONS:
		var path := "res://sons/%s.%s" % [sound_name, extension]
		if ResourceLoader.exists(path):
			var player := AudioStreamPlayer.new()
			player.stream = load(path)
			player.finished.connect(player.queue_free)
			add_child(player)
			player.play()
			return
