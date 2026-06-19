extends Node3D

func _ready() -> void:
	# Verificamos que exista la región de navegación
	var nav_region = $NavigationRegion3D
	if not nav_region:
		print("¡Ojo, Simón! Te falta crear el nodo NavigationRegion3D en el editor.")
		return
		
	# =========================================================
	# 🟢 NIVEL 1: LABERINTO DE COLUMNAS (Centro-Izquierda)
	# =========================================================
	var cant_columnas = 6
	for i in range(cant_columnas):
		var columna = CSGBox3D.new()
		columna.name = "Columna_Auto_" + str(i)
		columna.size = Vector3(1.5, 4.0, 1.5)
		columna.use_collision = true
		# Las esparcimos en una fila espaciada
		columna.position = Vector3(-15.0 + (i * 5.0), 2.0, -10.0)
		nav_region.add_child(columna)

	# =========================================================
	# 🟡 NIVEL 2: EL CIRCUITO EN "U" (Esquina Inferior Derecha)
	# =========================================================
	# Necesitamos 3 paredes para armar la U: Izquierda, Fondo y Derecha
	var posiciones_u = [
		Vector3(10.0, 2.0, 15.0),  # Pared Izquierda de la U
		Vector3(15.0, 2.0, 20.0),  # Pared del Fondo de la U
		Vector3(20.0, 2.0, 15.0)   # Pared Derecha de la U
	]
	var tamaños_u = [
		Vector3(1.0, 4.0, 10.0),   # Larga hacia el frente
		Vector3(11.0, 4.0, 1.0),   # Ancha para tapar el fondo
		Vector3(1.0, 4.0, 10.0)    # Larga hacia el frente
	]
	
	for i in range(3):
		var pared_u = CSGBox3D.new()
		pared_u.name = "Pared_U_" + str(i)
		pared_u.size = tamaños_u[i]
		pared_u.use_collision = true
		pared_u.position = posiciones_u[i]
		nav_region.add_child(pared_u)

	# =========================================================
	# 🔴 NIVEL 3: CALLEJÓN SIN SALIDA (Esquina Superior Derecha)
	# =========================================================
	# Una habitación cerrada con una entrada estrecha
	var posiciones_callejon = [
		Vector3(10.0, 2.0, -20.0), # Pared lateral 1
		Vector3(20.0, 2.0, -20.0), # Pared lateral 2
		Vector3(15.0, 2.0, -25.0), # Pared del fondo
		Vector3(11.5, 2.0, -15.0)  # Muro frontal (deja un hueco/puerta a la derecha)
	]
	var tamaños_callejon = [
		Vector3(1.0, 4.0, 10.0),
		Vector3(1.0, 4.0, 10.0),
		Vector3(11.0, 4.0, 1.0),
		Vector3(4.0, 4.0, 1.0) # Muro corto para hacer la "puerta"
	]
	
	for i in range(4):
		var pared_c = CSGBox3D.new()
		pared_c.name = "Pared_Callejon_" + str(i)
		pared_c.size = tamaños_callejon[i]
		pared_c.use_collision = true
		pared_c.position = posiciones_callejon[i]
		nav_region.add_child(pared_c)

	# =========================================================
	# ⚡ HORNEADO FINAL AUTOMÁTICO
	# =========================================================
	# Esperamos un milisegundo a que Godot procese los nodos en el árbol antes de hornear
	await get_tree().process_frame
	nav_region.bake_navigation_mesh()
	print("¡Gimnasio de pruebas generado y horneado con éxito, Simón!")
	
# Esperamos a que Godot asimile todos los cubos nuevos en el mapa
	await get_tree().process_frame
	
	# Horneamos la región de navegación con todo lo que tiene adentro
	nav_region.bake_navigation_mesh()
	print("¡Gimnasio horneado con éxito!")
	
	# Le damos una orden de destino al bot justo después de hornear
	await get_tree().process_frame
	if has_node("Enemigo") and has_node("player"):
		$Enemigo.establecer_destino($player.global_position)
