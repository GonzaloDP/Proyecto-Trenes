extends Node

@onready var mi_personaje: CharacterBody2D = get_parent()

var retroceso_pendiente: Vector2 = Vector2.ZERO
var desaceleracion_retroceso: float = 1000.0

var en_retroceso: bool = false
var duracion_retroceso: float = 0.25
var tiempo_retroceso: float = 0.0

func tomar_daño(daño: int, direccion: Vector2, fuerza: float): #Nuestro player recibe el daño acá
	mi_personaje.vida_actual -= daño
	
	retroceso_pendiente = direccion.normalized() * fuerza
	en_retroceso = true
	tiempo_retroceso = duracion_retroceso
	
	if mi_personaje.vida_actual <= 0:
		morir()

func aplicar_retroceso(_delta: float):
	if not en_retroceso:
		return
	
	tiempo_retroceso -= _delta
	
	retroceso_pendiente = retroceso_pendiente.move_toward(Vector2.ZERO, desaceleracion_retroceso * _delta)
	
	if tiempo_retroceso <= 0.0:
		en_retroceso = false
		retroceso_pendiente = Vector2.ZERO

func morir(): #Con esto muere xd
	mi_personaje.queue_free()
