extends CharacterBody2D

@export var speed = 200
@export var damage = 20

@onready var anim = $AnimatedSprite2D
@onready var attack_area = $AttackArea

var attacking = false

func _physics_process(delta):
	mover()

	# Detectar tecla E directamente
	if Input.is_key_pressed(KEY_E) and not attacking:
		atacar()


func mover():
	var dir = Vector2.ZERO

	if Input.is_key_pressed(KEY_A):
		dir.x -= 1
	if Input.is_key_pressed(KEY_D):
		dir.x += 1
	if Input.is_key_pressed(KEY_W):
		dir.y -= 1
	if Input.is_key_pressed(KEY_S):
		dir.y += 1

	velocity = dir.normalized() * speed
	move_and_slide()
	
	
func atacar():
	attacking = true
	anim.play("attack")

	attack_area.monitoring = true

	for body in attack_area.get_overlapping_bodies():
		if body.has_method("recibir_dano"):
			body.recibir_dano(damage)

	await get_tree().create_timer(0.2).timeout
	attack_area.monitoring = false

	await anim.animation_finished
	attacking = false
	
	
