extends Node #Script creado para tomar a los personajes

@onready var mi_enemigo: CharacterBody2D = get_parent() #Referencia para tomar el primer nodo del árbol del enemigo

func _ready() -> void:
	tomar_personaje()

func tomar_personaje(): #Se fija que no tenga personajes tomados y le asigna uno dentro de la escena actual, sin importar el nivel
	if mi_enemigo.personaje == null:
		mi_enemigo.personaje = get_tree().current_scene.get_node("Personaje")
