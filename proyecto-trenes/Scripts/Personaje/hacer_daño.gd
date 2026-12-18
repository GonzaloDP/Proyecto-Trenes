extends Node

@onready var mi_personaje: CharacterBody2D = get_parent()
@onready var area_de_golpe = mi_personaje.get_node("Ataques")

var daño: int = 0

func cambiar_daño(daño_elegido: int): #Acá se elije el daño dependiendo lo que se aprete
	daño = daño_elegido

func _on_ataques_body_entered(body: Node2D) -> void: #Una señal que es llamada cada vez que se ataca y si hay un cuerpo dentro del área de golpeo
	if body.is_in_group("enemigos"):
		body.tomar_daño.tomar_daño(daño)
