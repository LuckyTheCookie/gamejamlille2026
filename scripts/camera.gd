extends Camera2D

@export var max_zoom := 1.2
@export var margin := 260.0
@export var max_distance := 1100.0
@export var smoothness := 6.0


func _ready() -> void:
	process_physics_priority = 10
	make_current()


func _physics_process(delta: float) -> void:
	var players := get_tree().get_nodes_in_group("players")
	if players.size() < 2:
		return

	var first: Node2D = players[0]
	var second: Node2D = players[1]

	var weight := minf(smoothness * delta, 1.0)

	var middle := (first.global_position + second.global_position) / 2
	global_position = global_position.lerp(middle + Vector2(0, -70), weight)

	var distance := (first.global_position - second.global_position).abs()
	var screen := get_viewport_rect().size
	var new_zoom := minf(max_zoom, screen.x / (distance.x + margin))
	new_zoom = minf(new_zoom, screen.y / (distance.y + margin))
	for zone in get_tree().get_nodes_in_group("camera_zones"):
		if zone.has_player():
			new_zoom = minf(new_zoom, zone.zoom_level)

	zoom = zoom.lerp(Vector2(new_zoom, new_zoom), weight)


func limit_speed(player: Node2D, speed_x: float) -> float:
	for other in get_tree().get_nodes_in_group("players"):
		var gap: float = player.global_position.x - other.global_position.x
		if absf(gap) >= max_distance and signf(speed_x) == signf(gap):
			return 0.0
	return speed_x
