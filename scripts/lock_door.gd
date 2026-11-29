extends StaticBody2D

@onready var collision: CollisionShape2D = $Collision
@onready var sensor: Area2D = $Sensor


func _physics_process(_delta: float) -> void:
	for player in sensor.get_overlapping_bodies():
		for key in get_tree().get_nodes_in_group("keys"):
			if key.holder == player:
				_open(key)
				return


func _open(key: Node) -> void:
	set_physics_process(false)
	key.queue_free()
	Sounds.play("door")
	collision.set_deferred("disabled", true)
	var tween := create_tween()
	tween.tween_property(self, "modulate:a", 0.0, 0.4)
	tween.tween_callback(queue_free)
