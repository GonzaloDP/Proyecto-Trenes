extends Node

@onready var mi_personaje: CharacterBody2D = get_parent()

var retroceso_pendiente: Vector2 = Vector2.ZERO
var desaceleracion_retroceso: float = 1000.0

func tomar_daño(daño: int, direccion: Vector2, fuerza: float): #Nuestro player recibe el daño acá
	mi_personaje.vida_actual -= daño
	
	retroceso_pendiente = direccion.normalized() * fuerza
	
	if mi_personaje.vida_actual <= 0:
		morir()

func aplicar_retroceso(_delta: float):
	retroceso_pendiente = retroceso_pendiente.move_toward(Vector2.ZERO, desaceleracion_retroceso * _delta)

func morir(): #Con esto muere xd
	mi_personaje.queue_free()
