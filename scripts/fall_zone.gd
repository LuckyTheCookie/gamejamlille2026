@tool
extends Area2D

@export var size := Vector2(300, 100):
	set(value):
		size = value
		_apply_size()


func _ready() -> void:
	_apply_size()
	if not Engine.is_editor_hint():
		body_entered.connect(_on_body_entered)


func _on_body_entered(player: Node2D) -> void:
	player.respawn()


func _apply_size() -> void:
	if not is_node_ready():
		return
	$Shape.shape.size = size
	$Shape.position = Vector2(0, -size.y / 2)
