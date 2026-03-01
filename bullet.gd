extends CharacterBody2D

@export var speed = 800
var direction = Vector2.ZERO

func _physics_process(delta):
	position += direction * speed * delta

func _ready():
	connect("body_entered", _on_body_entered)

func _on_body_entered(body):
	queue_free()
