extends TileMapLayer

@export var active := false:
	set(value):
		active = value
		_update()


func _ready() -> void:
	_update()


func _update() -> void:
	visible = active
	collision_enabled = active
