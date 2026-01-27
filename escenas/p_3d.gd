extends CharacterBody3D

@export var walk_speed = 4.0
@export var tile_size = 2.0 

var is_moving = false
var target_pos = Vector3.ZERO
var initial_pos = Vector3.ZERO
var percent_moved = 0.0
var recuerdos_recogidos = 0

# Referencia al Sprite (Asegúrate que el nombre coincida: Sprite3D o AnimatedSprite3D)
@onready var sprite = $AnimatedSprite3D 
@onready var ray = $RayCast3D

func _ready():
	add_to_group("jugador")
	# Animación inicial (Quieto)
	play_animation("Quieto", false)

func _physics_process(delta):
	if is_moving:
		move_player(delta)
	else:
		process_input()

func process_input():
	var input_vector = Vector2.ZERO
	if Input.is_action_pressed("ui_right"): input_vector.x = 1
	elif Input.is_action_pressed("ui_left"): input_vector.x = -1
	elif Input.is_action_pressed("ui_up"): input_vector.y = -1
	elif Input.is_action_pressed("ui_down"): input_vector.y = 1

	if input_vector != Vector2.ZERO:
		var direction = Vector3(input_vector.x, 0, input_vector.y)
		
		# --- LÓGICA DE ANIMACIÓN ---
		actualizar_animacion(input_vector)
		
		ray.target_position = direction * tile_size
		ray.force_raycast_update()
		
		if !ray.is_colliding():
			initial_pos = global_position
			target_pos = global_position + (direction * tile_size)
			is_moving = true
			percent_moved = 0.0
	else:
		# Si no hay input y no se mueve, volver a Quieto
		if !is_moving:
			play_animation("Quieto", sprite.flip_h)

func actualizar_animacion(input):
	# Invertir sprite si va a la izquierda
	if input.x != 0:
		sprite.flip_h = (input.x < 0)
	
	# Elegir animación según dirección
	if input.y < 0: # Arriba
		play_animation("Arriba_derecha", sprite.flip_h)
	elif input.y > 0: # Abajo
		play_animation("Abajo_derecha", sprite.flip_h)
	else: # Solo derecha o izquierda
		play_animation("Abajo_derecha", sprite.flip_h) 

func play_animation(anim_name: String, flip: bool):
	# Si usas AnimatedSprite3D:
	if sprite is AnimatedSprite3D:
		sprite.play(anim_name)
	sprite.flip_h = flip

func move_player(delta):
	percent_moved += walk_speed * delta
	if percent_moved >= 1.0:
		global_position = target_pos
		is_moving = false
		# Al terminar de moverse, si no hay teclas presionadas, vuelve a quieto
		if !Input.is_anything_pressed():
			play_animation("Quieto", sprite.flip_h)
	else:
		global_position = initial_pos.lerp(target_pos, percent_moved)

func agregar_recuerdo():
	play_animation("Recoger", sprite.flip_h)
	recuerdos_recogidos += 1
	print("¡Recuerdo obtenido! Total: ", recuerdos_recogidos)
