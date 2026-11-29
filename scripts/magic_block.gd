extends StaticBody2D

@export var target: Node2D
@export_multiline var message := ""

var is_used := false

@onready var sprite: Sprite2D = $Sprite
@onready var coin: Sprite2D = $Coin
@onready var bubble: Label = $Message


func hit() -> void:
	if is_used:
		return
	is_used = true
	sprite.region_rect.position = Vector2(10, 1) * 18
	Sounds.play("magic_block")
	var tween := create_tween()
	tween.tween_property(sprite, "position:y", 15.0, 0.08)
	tween.tween_property(sprite, "position:y", 27.0, 0.08)
	if target:
		target.active = true
	else:
		_pop_coin()
	if message != "":
		_show_message()


func _show_message() -> void:
	bubble.text = message
	bubble.offset_left = 27
	bubble.offset_right = 27
	bubble.show()
	var tween := create_tween()
	tween.tween_interval(4.0)
	tween.tween_property(bubble, "modulate:a", 0.0, 0.5)
	tween.tween_callback(bubble.hide)


func _pop_coin() -> void:
	coin.show()
	var tween := create_tween()
	tween.tween_property(coin, "position:y", -80.0, 0.35)
	tween.tween_property(coin, "modulate:a", 0.0, 0.2)
	tween.tween_callback(coin.hide)
