extends Camera3D

# Guardamos la altura fija a la que pusiste la cámara (8 metros)
@export var altura: float = 8.0

# Variable para arrastrar o buscar al enemigo
var objetivo: Node3D

func _ready() -> void:
	# Buscamos al bot en la escena por su nombre exacto
	# Si tu nodo se llama diferente (ej: "Enemigo"), cámbialo aquí
	objetivo = get_parent().get_node_or_null("Enemigo")
	
	if not objetivo:
		print("¡Ojo! La cámara no encontró al nodo 'Enemigo' en la raíz.")

func _process(_delta: float) -> void:
	if objetivo:
		# Copiamos la posición X y Z del bot, pero clavamos la Y en 8 metros
		global_position.x = objetivo.global_position.x
		global_position.z = objetivo.global_position.z
		global_position.y = altura
		
		# Forzamos a que la rotación se mantenga exactamente como la configuraste
		global_rotation_degrees = Vector3(-90.0, 0.0, 0.0)
