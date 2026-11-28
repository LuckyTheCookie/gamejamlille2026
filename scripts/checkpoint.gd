@tool
extends Area2D

var _touched_by := []


func _ready() -> void:
	collision_mask = 2

	var shape := CollisionShape2D.new()
	shape.shape = RectangleShape2D.new()
	shape.shape.size = Vector2(40, 200)
	shape.position = Vector2(0, -100)
	add_child(shape)

	body_entered.connect(_on_body_entered)


func _on_body_entered(player: Node2D) -> void:
	if player in _touched_by:
		return
	_touched_by.append(player)
	player.spawn_point = global_position
	Sounds.play("checkpoint")
	queue_redraw()


func _draw() -> void:
	var color := Color.GRAY if _touched_by.is_empty() else Color.GREEN
	draw_rect(Rect2(-12, -24, 24, 24), color)
