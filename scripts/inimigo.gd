extends Node2D

var direction = 1

@onready var laser_direita = $LaserDireita
@onready var laser_esquerda = $LaserEsquerda
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D


func _process(delta):
	if laser_direita.is_colliding():
		direction = -1
		animated_sprite_2d.flip_h = true
	if laser_esquerda.is_colliding():
		direction = 1
		animated_sprite_2d.flip_h = false
	position.x += direction * 60 * delta
	if direction != 0:
		animated_sprite_2d.play("correr")
	else:
		animated_sprite_2d.play("default")
	
