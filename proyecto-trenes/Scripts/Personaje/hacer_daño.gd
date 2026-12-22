extends Node

@onready var mi_personaje: CharacterBody2D = get_parent()

var daño: int = 0
var fuerza_retroceso: float = 500.0

func cambiar_daño(daño_elegido: int): #Acá se elije el daño dependiendo lo que se aprete
	daño = daño_elegido

func _on_ataques_body_entered(body: Node2D) -> void: #Una señal que es llamada cada vez que se ataca y si hay un cuerpo dentro del área de golpeo
	if body.is_in_group("enemigos"):
		var direccion = (body.global_position - mi_personaje.global_position).normalized() #Tomamos ambas posiciones globales y la normalizamos, es decir las dejamos en 1 para saber en que dirección tenemos que retroceder
		
		body.get_node("TomarDaño").tomar_daño(daño, direccion, fuerza_retroceso)
