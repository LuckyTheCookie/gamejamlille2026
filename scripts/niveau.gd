extends Node2D

@export var fall_limit := 800.0


func _physics_process(_delta: float) -> void:
	for player in get_tree().get_nodes_in_group("players"):
		if player.global_position.y > fall_limit:
			player.respawn()
