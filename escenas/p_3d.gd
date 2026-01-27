extends CharacterBody3D

@export var walk_speed = 4.0
@export var tile_size = 2.0 # Tamaño de la cuadrícula en metros

var is_moving = false
var target_pos = Vector3.ZERO
var initial_pos = Vector3.ZERO
var percent_moved = 0.0
var recuerdos_recogidos = 0

@onready var ray = $RayCast3D

func _ready():
	# Esto le pone una "etiqueta" invisible al personaje
	add_to_group("jugador")
	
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
		
		# IMPORTANTE: El RayCast debe apuntar hacia donde vas
		ray.target_position = direction * tile_size
		ray.force_raycast_update()
		
		if !ray.is_colliding():
			initial_pos = global_position
			target_pos = global_position + (direction * tile_size)
			is_moving = true
			percent_moved = 0.0

func move_player(delta):
	percent_moved += walk_speed * delta
	if percent_moved >= 1.0:
		global_position = target_pos
		is_moving = false
	else:
		global_position = initial_pos.lerp(target_pos, percent_moved)

# Esta función la llamará el Recuerdo al tocarte
func agregar_recuerdo():
	recuerdos_recogidos += 1
	print("¡Recuerdo obtenido! Total: ", recuerdos_recogidos)
