extends CanvasLayer

@export var fade_duration := 2.0
@export var title_duration := 3.0
@export var text_fade := 0.8

@onready var black: ColorRect = $Black
@onready var end_title: Label = $EndTitle
@onready var next_title: Label = $NextTitle
@onready var outro: AudioStreamPlayer = $Outro


func play(next_scene: String, old_music: AudioStreamPlayer) -> void:
	var fade := create_tween().set_parallel()
	fade.tween_property(black, "modulate:a", 1.0, fade_duration)
	if old_music:
		fade.tween_property(old_music, "volume_db", -60.0, fade_duration)
	await fade.finished
	if old_music:
		old_music.stop()

	outro.play()
	var titles := create_tween()
	titles.tween_property(end_title, "modulate:a", 1.0, text_fade)
	titles.tween_interval(title_duration)
	titles.tween_property(end_title, "modulate:a", 0.0, text_fade)
	titles.tween_property(next_title, "modulate:a", 1.0, text_fade)
	titles.tween_interval(title_duration)
	await titles.finished

	get_tree().change_scene_to_file(next_scene)
	await get_tree().scene_changed
	var new_music: AudioStreamPlayer = get_tree().current_scene.get_node_or_null("Music")
	if new_music:
		new_music.stop()

	var remaining := maxf(outro.stream.get_length() - outro.get_playback_position(), 1.0)
	var reveal := create_tween().set_parallel()
	reveal.tween_property(black, "modulate:a", 0.0, remaining)
	reveal.tween_property(next_title, "modulate:a", 0.0, remaining)
	await reveal.finished
	if outro.playing:
		await outro.finished

	if new_music:
		new_music.play()
	queue_free()
