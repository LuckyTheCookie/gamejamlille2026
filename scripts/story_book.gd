extends Area2D

@export var book_scene: PackedScene

var book: AnimatedSprite2D
var is_closing := false

@onready var prompt: Label = $Prompt
@onready var reader: CanvasLayer = $Reader
@onready var pages: Node2D = $Reader/Pages


func _physics_process(_delta: float) -> void:
	prompt.visible = book == null and not get_overlapping_bodies().is_empty()


func _unhandled_input(event: InputEvent) -> void:
	if book == null:
		for player in get_overlapping_bodies():
			if event.is_action_pressed(player.prefix + "_down"):
				_open()
				return
		return
	if is_closing:
		return
	if event.is_action_pressed("p1_down") or event.is_action_pressed("p2_down"):
		_close()
	elif event.is_action_pressed("p1_right") or event.is_action_pressed("p2_right"):
		book.next_page()
	elif event.is_action_pressed("p1_left") or event.is_action_pressed("p2_left"):
		book.prev_page()


func _open() -> void:
	_set_players_frozen(true)
	var screen := get_viewport_rect().size
	pages.position = screen / 2
	book = book_scene.instantiate()
	var fit := minf(2.0, screen.x / 520.0)
	book.scale = Vector2(fit, fit)
	reader.show()
	pages.add_child(book)
	Sounds.play("book_open")


func _close() -> void:
	if book.busy:
		return
	is_closing = true
	await book.close_book()
	book.queue_free()
	book = null
	is_closing = false
	reader.hide()
	_set_players_frozen(false)


func _set_players_frozen(frozen: bool) -> void:
	for player in get_tree().get_nodes_in_group("players"):
		player.set_physics_process(not frozen)
		if frozen:
			player.velocity = Vector2.ZERO
			player.glide_sound.stop()
			player.sprite.pause()
