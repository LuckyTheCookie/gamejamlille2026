extends Node
# Gestion du son

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

const EXTENSIONS := ["wav", "ogg", "mp3"]

func jouer(nom: String) -> void:
	for extension in EXTENSIONS:
		var chemin := "res://sons/%s.%s" % [nom, extension]
		if ResourceLoader.exists(chemin):
			var lecteur := AudioStreamPlayer.new()
			lecteur.stream = load(chemin)
			lecteur.finished.connect(lecteur.queue_free)  # se supprime à la fin
			add_child(lecteur)
			lecteur.play()
			return
			
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
