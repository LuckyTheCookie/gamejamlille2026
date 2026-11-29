extends CharacterBody2D

@export_enum("banane", "fraise") var character := "banane"
@export var prefix := "p1"

@export_group("Movement")
@export var speed := 260.0
@export var jump_force := 560.0
@export var gravity := 1400.0
@export var coyote_time := 0.1

@export_group("Glide")
@export var can_glide := false
@export var glide_speed := 80.0

@export_group("Slide")
@export var can_slide := false
@export var slide_speed := 440.0
@export var slide_duration := 0.7

const WIDTH := 36.0
const STAND_HEIGHT := 56.0
const LOW_HEIGHT := 28.0

var coyote_timer := 0.0
var facing := 1.0
var is_gliding := false
var is_crouching := false
var slide_timer := 0.0
var spawn_point := Vector2.ZERO

@onready var collision: CollisionShape2D = $Collision
@onready var sprite: AnimatedSprite2D = $Sprite
@onready var glide_sound: AudioStreamPlayer = $GlideSound


func _ready() -> void:
	add_to_group("players")
	spawn_point = global_position
	collision.shape = RectangleShape2D.new()
	_set_height(STAND_HEIGHT)
	if character == "banane":
		sprite.scale = Vector2(0.65, 0.65)
		sprite.offset.y = -52
	else:
		sprite.scale = Vector2(0.55, 0.55)
		sprite.offset.y = -48


func _physics_process(delta: float) -> void:
	var direction := Input.get_axis(prefix + "_left", prefix + "_right")
	if direction != 0:
		facing = signf(direction)

	coyote_timer = coyote_time if is_on_floor() else coyote_timer - delta
	velocity.y += gravity * delta
	_update_slide(direction, delta)
	if slide_timer > 0:
		velocity.x = facing * slide_speed
	else:
		velocity.x = direction * speed

	if Input.is_action_just_pressed(prefix + "_jump") and coyote_timer > 0 and not is_crouching:
		velocity.y = -jump_force
		coyote_timer = 0
		Sounds.play("jump_" + character)

	is_gliding = can_glide and not is_on_floor() and velocity.y > 0 \
			and Input.is_action_pressed(prefix + "_jump")
	if is_gliding:
		velocity.y = minf(velocity.y, glide_speed)
	_update_glide_sound()

	var camera := get_viewport().get_camera_2d()
	if camera and camera.has_method("limit_speed"):
		velocity.x = camera.limit_speed(self, velocity.x)

	move_and_slide()
	_hit_ceiling()
	_animate(direction)


func _hit_ceiling() -> void:
	for i in get_slide_collision_count():
		var hit := get_slide_collision(i)
		if hit.get_normal().y > 0.7 and hit.get_collider().has_method("hit"):
			hit.get_collider().hit()


func _update_glide_sound() -> void:
	if is_gliding and not glide_sound.playing:
		glide_sound.play()
	elif not is_gliding and glide_sound.playing:
		glide_sound.stop()


func respawn() -> void:
	glide_sound.stop()
	global_position = spawn_point
	velocity = Vector2.ZERO
	slide_timer = 0
	_set_crouching(false)
	reset_physics_interpolation()
	Sounds.play("fall")


func _update_slide(direction: float, delta: float) -> void:
	if not can_slide:
		return
	if not is_crouching and is_on_floor() and direction != 0 \
			and Input.is_action_just_pressed(prefix + "_down"):
		slide_timer = slide_duration
		_set_crouching(true)
		Sounds.play("slide")
	if not is_crouching:
		return
	slide_timer -= delta
	if not is_on_floor() or is_on_wall():
		slide_timer = 0
	if slide_timer <= 0 and _has_room_to_stand():
		_set_crouching(false)


func _set_crouching(value: bool) -> void:
	is_crouching = value
	_set_height(LOW_HEIGHT if value else STAND_HEIGHT)


func _has_room_to_stand() -> bool:
	var shape := RectangleShape2D.new()
	shape.size = Vector2(WIDTH - 2, STAND_HEIGHT - 2)
	var query := PhysicsShapeQueryParameters2D.new()
	query.shape = shape
	query.transform = Transform2D(0, global_position + Vector2(0, -STAND_HEIGHT / 2))
	query.collision_mask = 1
	return get_world_2d().direct_space_state.intersect_shape(query, 1).is_empty()


func _set_height(height: float) -> void:
	collision.shape.size = Vector2(WIDTH, height)
	collision.position = Vector2(0, -height / 2)


func _animate(direction: float) -> void:
	sprite.flip_h = facing < 0
	if character == "fraise":
		sprite.offset.y = -55 if is_crouching else -48

	if is_crouching:
		if velocity.x != 0:
			sprite.play("fraise_slide")
		else:
			sprite.animation = "fraise_slide"
			sprite.pause()
	elif is_gliding and not is_on_floor():
		sprite.play("banane_fly")
	elif is_on_floor() and direction != 0:
		sprite.play(character)
	else:
		sprite.animation = character
		sprite.pause()
		sprite.frame = 0 if is_on_floor() else 1
