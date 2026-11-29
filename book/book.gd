extends AnimatedSprite2D
## Interactive book exported by Book Page Turn Maker (antahonist.itch.io).
## Click the right half (or press Right) = next page, left half (or Left) = previous page.
## Call open_book(), next_page(), prev_page(), go_to(spread), close_book() from your own code.

signal page_changed(spread: int)

@export var spreads := 1
@export var open_on_ready := true
@export var spine_x := 0.0   ## spine position relative to the sprite centre, in pixels (before scale)

var spread := 0
var busy := false


func _ready() -> void:
	if open_on_ready:
		open_book()
	else:
		_show(0)


func _show(i: int) -> void:
	spread = i
	play("spread_%d" % i)
	page_changed.emit(i)


func _run(anim: String, backwards := false) -> void:
	if backwards:
		play_backwards(anim)
	else:
		play(anim)
	await animation_finished


func open_book() -> void:
	if busy:
		return
	busy = true
	if sprite_frames.has_animation("open"):
		await _run("open")
	_show(0)
	busy = false


func close_book() -> void:
	if busy:
		return
	busy = true
	if sprite_frames.has_animation("fade_%d" % spread):
		await _run("fade_%d" % spread)
	if sprite_frames.has_animation("close"):
		await _run("close")
	busy = false


func next_page() -> void:
	if busy or spread >= spreads - 1:
		return
	busy = true
	await _run("turn_%d" % spread)
	_show(spread + 1)
	busy = false


func prev_page() -> void:
	if busy or spread <= 0:
		return
	busy = true
	await _run("turn_%d" % (spread - 1), true)
	_show(spread - 1)
	busy = false


func go_to(target: int) -> void:
	target = clampi(target, 0, spreads - 1)
	while spread != target and not busy:
		if target > spread:
			await next_page()
		else:
			await prev_page()


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_right"):
		next_page()
	elif event.is_action_pressed("ui_left"):
		prev_page()
	elif event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		var p := to_local(get_global_mouse_position())
		var half := sprite_frames.get_frame_texture(animation, 0).get_size() * 0.5
		if absf(p.x) <= half.x and absf(p.y) <= half.y:
			if p.x >= spine_x:
				next_page()
			else:
				prev_page()
