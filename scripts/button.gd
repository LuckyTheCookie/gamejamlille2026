@tool
extends Area2D

@export var target: Node2D

var is_pressed := false


func _ready() -> void:
	collision_mask = 2

	var shape := CollisionShape2D.new()
	shape.shape = RectangleShape2D.new()
	shape.shape.size = Vector2(50, 16)
	shape.position = Vector2(0, -8)
	add_child(shape)

	body_entered.connect(_on_body_entered)


func _on_body_entered(_player: Node2D) -> void:
	if is_pressed:
		return
	is_pressed = true
	target.active = true
	Sounds.play("button")
	queue_redraw()


func _draw() -> void:
	var height := 4.0 if is_pressed else 12.0
	var color := Color.GREEN if is_pressed else Color.ORANGE
	draw_rect(Rect2(-25, -height, 50, height), color)
