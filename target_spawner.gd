extends Marker3D

@export var escena_objetivo : PackedScene
@export var tiempo_respawn : float = 3.0

@onready var timer = $Timer

func _ready() -> void:
	timer.wait_time = tiempo_respawn
	timer.timeout.connect(_instanciar_objetivo)
	
	# CORRECCIÓN: Le decimos a Godot que ejecute la primera aparición
	# justo un milisegundo después, cuando el mapa esté 100% cargado
	_instanciar_objetivo.call_deferred()

func _instanciar_objetivo() -> void:
	if not escena_objetivo:
		print("⚠️ [Spawner] ¡Olvidaste asignar la escena_objetivo en el Inspector!")
		return
		
	# Verificación de seguridad para evitar caídas
	if not get_tree() or not get_tree().current_scene:
		print("⏳ [Spawner] Esperando a que la escena principal esté lista...")
		return

	# 1. Clonamos en memoria
	var nuevo_objetivo = escena_objetivo.instantiate()
	
	# 2. Lo soltamos en el mapa global
	get_tree().current_scene.add_child(nuevo_objetivo)
	
	# 3. Lo movemos a tu cruz de Marker3D
	nuevo_objetivo.global_position = global_position
	
	# 4. Escuchamos su muerte
	nuevo_objetivo.objeto_destruido.connect(_on_objetivo_destruido)
	print("🎯 [Spawner] Objetivo clonado con éxito en el mapa: ", nuevo_objetivo.name)

func _on_objetivo_destruido() -> void:
	print("⏳ [Spawner] Objetivo destruido. Iniciando temporizador...")
	timer.start()
