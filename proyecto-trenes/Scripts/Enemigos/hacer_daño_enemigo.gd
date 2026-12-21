extends Node

@onready var mi_enemigo: CharacterBody2D = get_parent()
@onready var daño_golpe = mi_enemigo.get_node("Ataque").daño_enemigo

func _on_area_golpe_body_entered(body: Node2D) -> void: #Acá es la lógica de a qué le pega
	if body.is_in_group("player"):
		body.tomar_daño.tomar_daño(daño_golpe)
