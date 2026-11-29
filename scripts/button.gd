extends Area2D

@export var target: Node2D

var is_pressed := false

@onready var visual: Polygon2D = $Visual


func _ready() -> void:
	body_entered.connect(_on_body_entered)


func _on_body_entered(_player: Node2D) -> void:
	if is_pressed:
		return
	is_pressed = true
	visual.scale.y = 0.33
	visual.color = Color.GREEN
	if target:
		target.active = true
	Sounds.play("button")
