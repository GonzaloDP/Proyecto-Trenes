extends Area2D

@export var id_ronda: int = 1 #Con esto le vamos a ir cambiando y probando manualmente las rondas, luego se le agregará un aumentador de rondas al terminarla

var activado: bool = false

func _on_body_entered(body: Node2D) -> void: #Quizás cambie a iniciar spawn, no lo sé, funciona con señales
	if body.is_in_group("player") and not activado:
		activado = true
		
		GameManager.activar_ronda(id_ronda)
