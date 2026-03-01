extends CharacterBody2D

@export var speed = 100
@export var distance = 200   # Cuánto se mueve antes de regresar

var start_position
var direction = -1   # Empieza moviéndose a la izquierda

func _ready():
	start_position = global_position

func _physics_process(delta):

	velocity.x = speed * direction
	move_and_slide()

	# Si se movió demasiado a la izquierda
	if global_position.x < start_position.x - distance:
		direction = 1

	# Si se movió demasiado a la derecha
	if global_position.x > start_position.x:
		direction = -1
