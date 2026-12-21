extends Node

@onready var mi_personaje: CharacterBody2D = get_parent()

func tomar_daño(daño: int): #Nuestro player recibe el daño acá
	mi_personaje.vida_actual -= daño
	
	if mi_personaje.vida_actual <= 0:
		morir()

func morir():
	mi_personaje.queue_free()
