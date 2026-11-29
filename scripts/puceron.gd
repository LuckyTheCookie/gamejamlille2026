@tool
extends Area2D

@export var speed := 60.0
@export var patrol_distance := 100.0:
	set(value):
		patrol_distance = value
		queue_redraw()

var is_dead := false
var start_x := 0.0
var direction := 1.0
var time := 0.0

@onready var sprite: Sprite2D = $Sprite


func _ready() -> void:
	if Engine.is_editor_hint():
		return
	start_x = position.x
	body_entered.connect(_on_body_entered)


func _physics_process(delta: float) -> void:
	if Engine.is_editor_hint() or is_dead:
		return
	position.x += direction * speed * delta
	if absf(position.x - start_x) >= patrol_distance:
		position.x = start_x + direction * patrol_distance
		direction = -direction
	time += delta
	sprite.frame = int(time * 6) % 2
	sprite.flip_h = direction < 0


func _on_body_entered(player: Node2D) -> void:
	if is_dead:
		return
	if player.velocity.y > 0 and not player.is_on_floor():
		player.velocity.y = -350
		_die()
	elif player.is_crouching:
		_die()
	else:
		player.respawn()


func _die() -> void:
	is_dead = true
	Sounds.play("squash")
	sprite.scale.y = 0.8
	sprite.position.y = -10
	var tween := create_tween()
	tween.tween_interval(0.3)
	tween.tween_property(self, "modulate:a", 0.0, 0.3)
	tween.tween_callback(queue_free)


func _draw() -> void:
	if Engine.is_editor_hint():
		draw_line(Vector2(-patrol_distance, -2), Vector2(patrol_distance, -2), Color.RED, 3)
