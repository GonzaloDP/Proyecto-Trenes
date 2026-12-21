extends Node #Código controlador del daño de los enemigos

@onready var mi_enemigo: CharacterBody2D = get_parent()

var retroceso_pendiente: Vector2 = Vector2.ZERO #Variable que controla la dirección a la que se movera el enemigo
var desaceleracion_retroceso: float = 1000.0 #Variable que controla la distancia a la que se mueve

func tomar_daño(daño: int, direccion: Vector2, fuerza: float): #Función que es llamada a través del daño del personaje
	print("Recibi tanto daño: ", daño)
	
	mi_enemigo.vida_actual -= daño
	
	retroceso_pendiente = direccion.normalized() * fuerza
	
	if mi_enemigo.vida_actual <= 0:
		morir()

func aplicar_retroceso(_delta: float): #Función que controla para dónde y cuanto se moverá
	retroceso_pendiente = retroceso_pendiente.move_toward(Vector2.ZERO, desaceleracion_retroceso * _delta) #La función integrada por godot "move_toward" hace que la velocidad disminuya hasta cero.

func morir(): #Literalmente si tiene cero o menos de vida, desaparece xd
	mi_enemigo.queue_free()
