@tool
extends Area2D

@export_multiline var text := "Astuce":
	set(value):
		text = value
		_show_text(text)

@export_enum("any", "banane", "fraise") var character := "any"
@export_enum("none", "jump", "glide", "slide") var action := "none"
@export var success_text := "Bravo !"

@export var unlock: TileMapLayer
@export_multiline var unlocked_text := ""

@export var size := Vector2(300, 200):
	set(value):
		size = value
		_apply_size()

@export var text_height := 130.0:
	set(value):
		text_height = value
		_show_text(text)

var is_done := false
var success_timer := 1.5

@onready var bubble: Label = $Bubble


func _ready() -> void:
	_apply_size()
	_show_text(text)
	if not Engine.is_editor_hint():
		bubble.modulate.a = 0.0


func _physics_process(delta: float) -> void:
	if Engine.is_editor_hint():
		return
	if unlock and unlock.active and bubble.text != unlocked_text:
		is_done = false
		action = "none"
		_show_text(unlocked_text)
	var is_shown := false
	if is_done:
		success_timer -= delta
		is_shown = success_timer > 0
	else:
		for player in get_overlapping_bodies():
			if character != "any" and player.character != character:
				continue
			is_shown = true
			if _has_done_action(player):
				_succeed()
				break
	bubble.modulate.a = move_toward(bubble.modulate.a, 1.0 if is_shown else 0.0, delta * 5)


func _has_done_action(player: Node2D) -> bool:
	match action:
		"jump":
			return player.velocity.y < -100
		"glide":
			return player.is_gliding
		"slide":
			return player.is_crouching
	return false


func _succeed() -> void:
	is_done = true
	_show_text(success_text)
	Sounds.play("success")


func _show_text(value: String) -> void:
	if not is_node_ready():
		return
	bubble.text = value
	bubble.offset_left = 0
	bubble.offset_right = 0
	bubble.offset_top = -text_height
	bubble.offset_bottom = -text_height


func _apply_size() -> void:
	if not is_node_ready():
		return
	$Shape.shape.size = size
	$Shape.position = Vector2(0, -size.y / 2)
