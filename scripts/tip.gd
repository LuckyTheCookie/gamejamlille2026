@tool
extends Area2D

@export_multiline var text := "Astuce":
	set(value):
		text = value
		_update()

@export_enum("any", "banane", "fraise") var character := "any"
@export_enum("none", "jump", "glide", "slide") var action := "none"
@export var success_text := "Bravo !"

@export var size := Vector2(300, 200):
	set(value):
		size = value
		_update()

@export var text_height := 130.0:
	set(value):
		text_height = value
		_update()

var is_done := false
var success_timer := 1.5
var _shape: CollisionShape2D
var _label: Label


func _ready() -> void:
	collision_mask = 2
	_shape = CollisionShape2D.new()
	_shape.shape = RectangleShape2D.new()
	add_child(_shape)
	_label = _create_label()
	add_child(_label)
	if not Engine.is_editor_hint():
		_label.modulate.a = 0.0
	_update()


func _physics_process(delta: float) -> void:
	if Engine.is_editor_hint():
		return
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
	_label.modulate.a = move_toward(_label.modulate.a, 1.0 if is_shown else 0.0, delta * 5)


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
	_set_label_text(success_text)
	Sounds.play("success")


func _create_label() -> Label:
	var style := StyleBoxFlat.new()
	style.bg_color = Color(1, 0.97, 0.9, 0.95)
	style.border_color = Color(0.25, 0.15, 0.1)
	style.set_border_width_all(3)
	style.set_corner_radius_all(12)
	style.set_content_margin_all(12)
	var label := Label.new()
	label.z_index = 10
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.add_theme_stylebox_override("normal", style)
	label.add_theme_color_override("font_color", Color(0.25, 0.15, 0.1))
	label.add_theme_font_size_override("font_size", 20)
	return label


func _set_label_text(value: String) -> void:
	_label.text = value
	_label.reset_size()
	_label.position = Vector2(-_label.size.x / 2, -text_height - _label.size.y)


func _update() -> void:
	queue_redraw()
	if _shape == null or _label == null:
		return
	_shape.shape.size = size
	_shape.position = Vector2(0, -size.y / 2)
	_set_label_text(text)


func _draw() -> void:
	if Engine.is_editor_hint():
		draw_rect(Rect2(-size.x / 2, -size.y, size.x, size.y), Color.YELLOW, false, 3)
