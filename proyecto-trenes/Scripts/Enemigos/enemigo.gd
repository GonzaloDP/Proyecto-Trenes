extends CharacterBody2D
class_name Enemigo #Clase Enemigo para referenciar como objeto independiente

@export var vida_maxima: int = 0 #Vida editable desde el inspector
@export var velocidad_movimiento: float = 0.0 #Velocidad de movimiento editable en el inspector
@export var distancia_ataque: float = 0.0 #Distancia a la cual ataca al player, editable desde el inspector

var personaje: CharacterBody2D = null #Referencia para tomar al personaje

func _ready() -> void:
	pass

func _process(_delta: float) -> void:
	pass
