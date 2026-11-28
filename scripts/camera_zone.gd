@tool
extends Area2D

@export var size := Vector2(900, 400):
	set(value):
		size = value
		_update()

@export var zoom_level := 0.7

var _shape: CollisionShape2D


func _ready() -> void:
	add_to_group("camera_zones")
	collision_mask = 2
	_shape = CollisionShape2D.new()
	_shape.shape = RectangleShape2D.new()
	add_child(_shape)
	_update()


func has_player() -> bool:
	return not get_overlapping_bodies().is_empty()


func _update() -> void:
	queue_redraw()
	if _shape == null:
		return
	_shape.shape.size = size
	_shape.position = Vector2(0, -size.y / 2)


func _draw() -> void:
	if Engine.is_editor_hint():
		draw_rect(Rect2(-size.x / 2, -size.y, size.x, size.y), Color.CYAN, false, 3)
