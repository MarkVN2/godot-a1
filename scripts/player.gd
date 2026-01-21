extends CharacterBody2D

# Variaveis da Movimentação
var velocidade = 100
var forca_pulo  = -400
var gravidade = 980 

#Sprite do Player
@onready var animated_sprite = $AnimatedSprite2D

func _physics_process(delta):
	velocity.x = 0
	
	# Movimentação
	if not is_on_floor():
		velocity.y += gravidade * delta
	if Input.is_action_pressed("esquerda"):
		velocity.x -= velocidade
		animated_sprite.flip_h = true;
	if Input.is_action_pressed("direita"):
		velocity.x += velocidade
		animated_sprite.flip_h = false;
	if Input.is_action_pressed("pulo") and is_on_floor():
		velocity.y = forca_pulo
	move_and_slide()
	
	# Animações
	if is_on_floor():
		if velocity.x != 0.0 and is_on_floor():
			animated_sprite.play("correr")	
		else:
			animated_sprite.play("idle")
	else:
		animated_sprite.play("pular")
