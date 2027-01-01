extends Node #Código controlador del daño de los enemigos

@onready var mi_enemigo: CharacterBody2D = get_parent()

var retroceso_pendiente: Vector2 = Vector2.ZERO #Variable que controla la dirección a la que se movera el enemigo
var desaceleracion_retroceso: float = 1000.0 #Variable que controla la distancia a la que se mueve

var en_retroceso: bool = false
var duracion_retroceso: float = 0.25
var tiempo_retroceso: float = 0.0

func tomar_daño(daño: int, direccion: Vector2, fuerza: float): #Función que es llamada a través del daño del personaje
	mi_enemigo.vida_actual -= daño
	
	retroceso_pendiente = direccion.normalized() * fuerza
	en_retroceso = true
	tiempo_retroceso = duracion_retroceso
	
	if mi_enemigo.vida_actual <= 0:
		morir()

func aplicar_retroceso(_delta: float): #Función que controla para dónde y cuanto se moverá
	if not en_retroceso:
		return
	
	tiempo_retroceso -= _delta
	
	retroceso_pendiente = retroceso_pendiente.move_toward(Vector2.ZERO, desaceleracion_retroceso * _delta) #La función integrada por godot "move_toward" hace que la velocidad disminuya hasta cero.
	
	if tiempo_retroceso <= 0.0:
		en_retroceso = false
		retroceso_pendiente = Vector2.ZERO

func morir(): #Literalmente si tiene cero o menos de vida, desaparece xd
	var _monedas = mi_enemigo.monedas.instantiate()
	mi_enemigo.get_parent().add_child(_monedas)
	_monedas.global_position = mi_enemigo.global_position
	
	mi_enemigo.derrotado.emit()
	mi_enemigo.queue_free() #Aca aparece un error que en un futuro puede generar problemas. INVESTIGAR COMO ARREGLAR
