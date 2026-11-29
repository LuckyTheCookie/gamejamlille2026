extends StaticBody2D

@onready var collision: CollisionShape2D = $Collision
@onready var sensor: Area2D = $Sensor
@onready var bales: Node2D = $Bales


func _physics_process(_delta: float) -> void:
	for player in sensor.get_overlapping_bodies():
		var side := signf(global_position.x + 54 - player.global_position.x)
		if player.slide_timer > 0 and player.facing == side:
			_break(player.facing)
			return


func _break(direction: float) -> void:
	set_physics_process(false)
	collision.set_deferred("disabled", true)
	Sounds.play("hay")
	var tween := create_tween().set_parallel()
	for i in bales.get_child_count():
		var bale: Sprite2D = bales.get_child(i)
		var push := Vector2(direction * (150 - i * 30), -90 + i * 50)
		tween.tween_property(bale, "position", bale.position + push, 0.4)
		tween.tween_property(bale, "rotation", direction * (1.2 - i * 0.3), 0.4)
	tween.tween_property(self, "modulate:a", 0.0, 0.4)
	tween.chain().tween_callback(queue_free)
