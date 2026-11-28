extends CharacterBody2D

@export_enum("banane", "fraise") var apparence := "banane"
@export var prefixe := "j1"

@export_group("Déplacement")
@export var vitesse := 260.0
@export var force_saut := 560.0
@export var gravite := 1400.0
@export var delai_coyote := 0.1

const LARGEUR := 36.0
const HAUTEUR_DEBOUT := 56.0

var temps_coyote := 0.0
var direction_regard := 1.0

@onready var collision: CollisionShape2D = $Collision


func _ready() -> void:
	add_to_group("joueurs")
	collision.shape = RectangleShape2D.new()
	_regler_hauteur(HAUTEUR_DEBOUT)


func _physics_process(delta: float) -> void:
	var direction := Input.get_axis(prefixe + "_gauche", prefixe + "_droite")
	if direction != 0:
		direction_regard = signf(direction)

	temps_coyote = delai_coyote if is_on_floor() else temps_coyote - delta
	velocity.y += gravite * delta
	velocity.x = direction * vitesse

	if Input.is_action_just_pressed(prefixe + "_saut") and temps_coyote > 0:
		velocity.y = -force_saut
		temps_coyote = 0
		Sons.jouer("saut")

	move_and_slide()
	queue_redraw()


func _regler_hauteur(hauteur: float) -> void:
	collision.shape.size = Vector2(LARGEUR, hauteur)
	collision.position = Vector2(0, -hauteur / 2)


func _draw() -> void:
	var couleur := Color.YELLOW if apparence == "banane" else Color.RED
	draw_rect(Rect2(-LARGEUR / 2, -HAUTEUR_DEBOUT, LARGEUR, HAUTEUR_DEBOUT), couleur)
