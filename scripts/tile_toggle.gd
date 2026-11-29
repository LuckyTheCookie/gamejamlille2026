extends TileMapLayer

@export var active := false:
	set(value):
		active = value
		_update()


func _ready() -> void:
	_update()


func _update() -> void:
	visible = active
	collision_enabled = active
	if active and is_node_ready():
		_lift_players()


func _lift_players() -> void:
	for player in get_tree().get_nodes_in_group("players"):
		while _is_inside_tile(player.global_position):
			player.global_position.y -= 1


func _is_inside_tile(feet: Vector2) -> bool:
	for x in [-17, 0, 17]:
		for y in [-55, -28, -1]:
			var cell := local_to_map(to_local(feet + Vector2(x, y)))
			if get_cell_source_id(cell) != -1:
				return true
	return false
