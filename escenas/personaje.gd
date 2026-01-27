extends CharacterBody2D

@export var walk_speed = 4.0  # Velocidad de la caminata
@export var tile_size = 32    # Tamaño de tu rejilla (píxeles)

var is_moving = false
var input_vector = Vector2.ZERO
var initial_position = Vector2.ZERO
var percent_moved_to_next_tile = 0.0

@onready var ray = $RayCast2D

func _ready():
	initial_position = position

func _physics_process(delta):
	if is_moving:
		move_player(delta)
	else:
		process_player_input()

func process_player_input():
	# Solo buscamos input si no nos estamos moviendo
	input_vector = Vector2.ZERO
	if Input.is_action_pressed("ui_right"):
		input_vector = Vector2.RIGHT
		
	elif Input.is_action_pressed("ui_left"):
		input_vector = Vector2.LEFT
	elif Input.is_action_pressed("ui_up"):
		input_vector = Vector2.UP
	elif Input.is_action_pressed("ui_down"):
		input_vector = Vector2.DOWN

	if input_vector != Vector2.ZERO:
		# Actualizar hacia dónde mira el RayCast para chocar con paredes
		ray.target_position = input_vector * tile_size
		ray.force_raycast_update()
		
		if !ray.is_colliding():
			initial_position = position
			is_moving = true

func move_player(delta):
	percent_moved_to_next_tile += walk_speed * delta
	
	if percent_moved_to_next_tile >= 1.0:
		# Llegamos al destino
		position = initial_position + (input_vector * tile_size)
		percent_moved_to_next_tile = 0.0
		is_moving = false
	else:
		# Movimiento suave interpolado
		position = initial_position + (input_vector * tile_size * percent_moved_to_next_tile)
