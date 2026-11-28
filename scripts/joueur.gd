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

const WIDTH := 36.0
const STAND_HEIGHT := 56.0

var coyote_timer := 0.0
var facing := 1.0
var is_gliding := false
var spawn_point := Vector2.ZERO

@onready var collision: CollisionShape2D = $Collision
@onready var sprite: AnimatedSprite2D = $Sprite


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
	velocity.x = direction * speed

	if Input.is_action_just_pressed(prefix + "_jump") and coyote_timer > 0:
		velocity.y = -jump_force
		coyote_timer = 0
		Sounds.play("jump")

	is_gliding = can_glide and not is_on_floor() and velocity.y > 0 \
			and Input.is_action_pressed(prefix + "_jump")
	if is_gliding:
		velocity.y = minf(velocity.y, glide_speed)

	var camera := get_viewport().get_camera_2d()
	if camera and camera.has_method("limit_speed"):
		velocity.x = camera.limit_speed(self, velocity.x)

	move_and_slide()
	_animate(direction)


func respawn() -> void:
	global_position = spawn_point
	velocity = Vector2.ZERO
	reset_physics_interpolation()
	Sounds.play("fall")


func _set_height(height: float) -> void:
	collision.shape.size = Vector2(WIDTH, height)
	collision.position = Vector2(0, -height / 2)


func _animate(direction: float) -> void:
	sprite.flip_h = facing < 0

	if is_gliding and not is_on_floor():
		sprite.play("banane_fly")
	elif is_on_floor() and direction != 0:
		sprite.play(character)
	else:
		sprite.animation = character
		sprite.pause()
		sprite.frame = 0 if is_on_floor() else 1
