extends Area2D

@export_file("*.tscn") var next_scene := "res://scenes/level-2.tscn"
@export var mix_duration := 1.5
@export var fade_duration := 2.0

var players_inside: Array[Node2D] = []

@onready var jar: Sprite2D = $Sprite
@onready var end_screen: CanvasLayer = $EndScreen
@onready var black: ColorRect = $EndScreen/Black
@onready var texts: Control = $EndScreen/Texts
@onready var outro: AudioStreamPlayer = $Outro


func _ready() -> void:
	body_entered.connect(_on_body_entered)


func _on_body_entered(player: Node2D) -> void:
	if player in players_inside:
		return
	players_inside.append(player)
	_catch(player)
	if players_inside.size() == get_tree().get_nodes_in_group("players").size():
		_finish()


func _catch(player: Node2D) -> void:
	player.set_physics_process(false)
	player.velocity = Vector2.ZERO
	player.sprite.pause()
	var side := -35.0 if players_inside.size() == 1 else 35.0
	var tween := create_tween()
	tween.tween_property(player, "global_position", global_position + Vector2(side, -180), 0.4)
	Sounds.play("jump_in")


func _finish() -> void:
	await get_tree().create_timer(0.5).timeout
	Sounds.play("blender")
	_shake()
	await get_tree().create_timer(mix_duration).timeout

	end_screen.show()
	var fade := create_tween().set_parallel()
	fade.tween_property(black, "modulate:a", 1.0, fade_duration)
	var music: AudioStreamPlayer = owner.get_node_or_null("Music") if owner else null
	if music:
		fade.tween_property(music, "volume_db", -60.0, fade_duration)
	await fade.finished
	if music:
		music.stop()

	outro.play()
	create_tween().tween_property(texts, "modulate:a", 1.0, 1.0)
	await outro.finished
	get_tree().change_scene_to_file(next_scene)


func _shake() -> void:
	var start := jar.position
	var tween := create_tween().set_loops()
	tween.tween_property(jar, "position", start + Vector2(6, 0), 0.04)
	tween.tween_property(jar, "position", start - Vector2(6, 0), 0.04)
	for player in players_inside:
		create_tween().tween_property(player, "rotation", TAU * 5, mix_duration + fade_duration)
