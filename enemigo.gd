extends CharacterBody3D

@export var velocidad: float = 5.0

@onready var nav_agent: NavigationAgent3D = $NavigationAgent3D

# El interruptor para iniciar la simulación
var activo: bool = false

func _ready() -> void:
	nav_agent.path_desired_distance = 0.6
	nav_agent.target_desired_distance = 0.6

func _process(_delta: float) -> void:
	# Al presionar ESPACIO, el bot despierta y busca su primer punto al azar
	if Input.is_physical_key_pressed(KEY_SPACE) and not activo:
		activo = true
		print("¡Exploración autónoma iniciada!")
		ir_a_punto_aleatorio()

func _physics_process(_delta: float) -> void:
	if not activo:
		return
		
	# ¡EL TRUCO CRUCIAL! Si el agente detecta que ya llegó a su destino actual...
	if nav_agent.is_navigation_finished():
		print("Llegué al destino. Calculando nueva ruta...")
		ir_a_punto_aleatorio() # Elige el siguiente punto inmediatamente
		return
		
	# Movimiento estándar sobre la alfombra azul
	var siguiente_posicion = nav_agent.get_next_path_position()
	var direccion = global_position.direction_to(siguiente_posicion)
	
	velocity.x = direccion.x * velocidad
	velocity.z = direccion.z * velocidad
	
	move_and_slide()

# Función para hacer que el bot elija un punto al azar en el mapa
func ir_a_punto_aleatorio() -> void:
	# Generamos coordenadas X y Z al azar basadas en el tamaño de tu suelo grande
	# Cambia el -25 y 25 si quieres que camine más lejos o más cerca del centro (0,0)
	var x_al_azar = randf_range(-25.0, 25.0)
	var z_al_azar = randf_range(-25.0, 25.0)
	
	# El destino será ese punto aleatorio a la altura del suelo (Y = 1.0)
	var destino_aleatorio = Vector3(x_al_azar, 1.0, z_al_azar)
	
	# Le pasamos el punto al NavigationAgent3D para que calcule la ruta esquivando los CSG
	nav_agent.target_position = destino_aleatorio
