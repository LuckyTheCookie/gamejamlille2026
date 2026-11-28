@tool
extends StaticBody2D

@export var taille := Vector2(100, 40):
	set(valeur):
		taille = valeur
		_update()

@export var couleur := Color(0.6, 0.42, 0.28):
	set(valeur):
		couleur = valeur
		queue_redraw()
		
@export var actif := true:
	set(valeur):
		actif = valeur
		_update()
		
var _collision: CollisionShape2D

func _ready() -> void:
	_collision = CollisionShape2D.new()
	_collision.shape = RectangleShape2D.new()
	add_child(_collision)
	_update()
	
func _update() -> void:
	queue_redraw()
	if _collision == null:
		return
	_collision.shape.size = taille
	_collision.position = taille / 2
	_collision.set_deferred("disabled", not actif)
	
func _draw() -> void:
	if actif:
		draw_rect(Rect2(Vector2.ZERO, taille), couleur)
		draw_rect(Rect2(Vector2.ZERO, Vector2(taille.x, minf(8, taille.y))), couleur.lightened(0.25))
	elif Engine.is_editor_hint():
		draw_rect(Rect2(Vector2.ZERO, taille), couleur, false, 2)
