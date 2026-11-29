extends Area2D

var holder: Node2D


func _ready() -> void:
	add_to_group("keys")
	body_entered.connect(_on_body_entered)


func _on_body_entered(player: Node2D) -> void:
	if holder:
		return
	holder = player
	Sounds.play("key")


func _physics_process(delta: float) -> void:
	if holder == null:
		return
	var goal: Vector2 = holder.global_position + Vector2(-holder.facing * 34, -58)
	global_position = global_position.lerp(goal, minf(10 * delta, 1.0))
