extends Area2D

var is_collected := false
var time := 0.0

@onready var sprite: Sprite2D = $Sprite


func _ready() -> void:
	body_entered.connect(_on_body_entered)


func _process(delta: float) -> void:
	time += delta
	sprite.frame = int(time * 4) % 2


func _on_body_entered(_player: Node2D) -> void:
	if is_collected:
		return
	is_collected = true
	Sounds.play("magic_block")
	var tween := create_tween().set_parallel()
	tween.tween_property(self, "position:y", position.y - 40, 0.3)
	tween.tween_property(self, "modulate:a", 0.0, 0.3)
	tween.chain().tween_callback(queue_free)
