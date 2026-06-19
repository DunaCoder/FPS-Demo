extends Node3D

func _ready() -> void:
	# Buscamos la región de navegación para meter las columnas ahí dentro
	var nav_region = $NavigationRegion3D 
	
	# Parámetros para nuestras columnas
	var cantidad_columnas = 8
	var separacion = 5.0
	
	for i in range(cantidad_columnas):
		# 1. Crear el cubo CSG de forma dinámica
		var columna = CSGBox3D.new()
		columna.name = "Columna_Auto_" + str(i)
		
		# 2. Darle el tamaño (1m ancho, 4m alto, 1m profundidad)
		columna.size = Vector3(1.0, 4.0, 1.0)
		
		# 3. ¡EL TRUCO CRUCIAL! Activamos la colisión por código
		columna.use_collision = true
		
		# 4. Posicionarlos en fila separados matemáticamente
		# Modifica el eje X para que no queden todas en el mismo punto
		columna.position = Vector3(i * separacion - 15.0, 2.0, 0.0)
		
		# 5. Meter la columna dentro del NavigationRegion3D
		nav_region.add_child(columna)
	
	# 6. Forzar a Godot a re-hornear el mapa azul con los nuevos cubos ya puestos
	nav_region.bake_navigation_mesh()
