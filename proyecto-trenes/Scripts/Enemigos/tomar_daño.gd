extends Node #Código controlador del daño de los enemigos

@onready var mi_enemigo: CharacterBody2D = get_parent()

func tomar_daño(daño: int): #Función que es llamada a través del daño del personaje
	mi_enemigo.vida_actual -= daño
	
	if mi_enemigo.vida_actual <= 0:
		morir()

func morir(): #Literalmente si tiene cero o menos de vida, desaparece xd
	mi_enemigo.queue_free()
