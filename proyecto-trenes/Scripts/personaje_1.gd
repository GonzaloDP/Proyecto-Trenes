extends CharacterBody2D
class_name Jugador #Se le agrega la clase Jugador a todos los personajes instanciados

@export var vida_maxima: int = 0 #Vida máxima con la que el pj comienza, en el inspector tienen que modificarlo.
@export var velocidad_movimiento: float = 0.0 #Velocidad con la que se mueve el personaje. Modifiquenlo dentro del inspector.

func _ready() -> void:
	add_to_group("player") #Apenas comienza el juego se crea y mete dentro del grupo de player.
