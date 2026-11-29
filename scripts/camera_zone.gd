@tool
extends Area2D

@export var size := Vector2(900, 400):
	set(value):
		size = value
		_apply_size()

@export var zoom_level := 0.7


func _ready() -> void:
	add_to_group("camera_zones")
	_apply_size()


func has_player() -> bool:
	return not get_overlapping_bodies().is_empty()


func _apply_size() -> void:
	if not is_node_ready():
		return
	$Shape.shape.size = size
	$Shape.position = Vector2(0, -size.y / 2)
