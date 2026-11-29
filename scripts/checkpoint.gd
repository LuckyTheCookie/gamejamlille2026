extends Area2D

var touched_by := []

@onready var square: Polygon2D = $Square


func _ready() -> void:
	body_entered.connect(_on_body_entered)


func _on_body_entered(player: Node2D) -> void:
	if player in touched_by:
		return
	touched_by.append(player)
	player.spawn_point = global_position
	square.color = Color.GREEN
	Sounds.play("checkpoint")
