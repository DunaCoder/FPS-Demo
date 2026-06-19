extends StaticBody3D
signal objeto_destruido

# --- ATRIBUTOS EDITABLES DESDE EL INSPECTOR (POO) ---
@export_category("Configuración Base")
@export var vida_maxima: float = 20.0

@export_category("Comportamiento de Destrucción")
# Usamos un enum para elegir qué pasa cuando muere el objeto
enum TipoDestruccion { ROMPER, EXPLOTAR, CONFIGURACION_CUSTOM }
@export var que_hace_al_morir: TipoDestruccion = TipoDestruccion.ROMPER

@export var fuerza_explosion: float = 10.0 # Atributo específico si explota

@onready var vida_actual: float = vida_maxima

# El método unificado que el Player va a llamar
func recibir_dano(cantidad: float) -> void:
	vida_actual -= cantidad
	print("📦 [", name, "] Impactado. Vida: ", vida_actual, "/", vida_maxima)
	
	if vida_actual <= 0:
		_evaluar_muerte()

func _evaluar_muerte() -> void:
	objeto_destruido.emit()
	# Polimorfismo basado en los atributos de la instancia
	match que_hace_al_morir:
		TipoDestruccion.ROMPER:
			_logica_romper()
		TipoDestruccion.EXPLOTAR:
			_logica_explotar()
		TipoDestruccion.CONFIGURACION_CUSTOM:
			_logica_custom()

func _logica_romper() -> void:
	print("💥 [", name, "] ¡Se rompió en mil pedazos de arcilla/madera!")
	queue_free()

func _logica_explotar() -> void:
	print("🔥 🔥 ¡BOOM! [", name, "] Explotó con una fuerza de: ", fuerza_explosion, " 🔥 🔥")
	# Aquí irá el daño en área más adelante
	queue_free()

func _logica_custom() -> void:
	print("⚙️ [", name, "] Activó un mecanismo o un evento especial.")
	queue_free()
