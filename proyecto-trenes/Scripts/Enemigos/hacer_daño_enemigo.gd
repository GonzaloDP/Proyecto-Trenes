extends Node

@onready var mi_enemigo: CharacterBody2D = get_parent()
@onready var daño_golpe = mi_enemigo.get_node("Ataque").daño_enemigo

var fuerza_retroceso: float = 500.0

func _on_area_golpe_body_entered(body: Node2D) -> void: #Acá es la lógica de a qué le pega
	if body.is_in_group("player"):
		var direccion = (body.global_position - mi_enemigo.global_position).normalized() #Tomamos ambas posiciones globales y la normalizamos, es decir las dejamos en 1 para saber en que dirección tenemos que retroceder
		
		body.get_node("TomarDaño").tomar_daño(daño_golpe, direccion, fuerza_retroceso)
