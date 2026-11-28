@tool
extends StaticBody2D

@export var size := Vector2(100, 40):
	set(value):
		size = value
		_update()

@export var color := Color(0.6, 0.42, 0.28):
	set(value):
		color = value
		queue_redraw()

@export var active := true:
	set(value):
		active = value
		_update()

var _collision: CollisionShape2D


func _ready() -> void:
	_collision = CollisionShape2D.new()
	_collision.shape = RectangleShape2D.new()
	add_child(_collision)
	_update()


func _update() -> void:
	queue_redraw()
	if _collision == null:
		return
	_collision.shape.size = size
	_collision.position = size / 2
	_collision.set_deferred("disabled", not active)


func _draw() -> void:
	if active:
		draw_rect(Rect2(Vector2.ZERO, size), color)
		draw_rect(Rect2(Vector2.ZERO, Vector2(size.x, minf(8, size.y))), color.lightened(0.25))
	elif Engine.is_editor_hint():
		draw_rect(Rect2(Vector2.ZERO, size), color, false, 2)
