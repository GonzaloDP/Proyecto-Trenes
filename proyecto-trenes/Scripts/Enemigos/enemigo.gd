extends CharacterBody2D
class_name Enemigo #Clase Enemigo para referenciar como objeto independiente
signal derrotado

@onready var tomar_daño = get_node("TomarDaño")

@export var vida_maxima: int = 0 #Vida editable desde el inspector
@export var velocidad_movimiento: float = 0.0 #Velocidad de movimiento editable en el inspector
@export var distancia_ataque: float = 0.0 #Distancia a la cual ataca al player, editable desde el inspector

var personaje: CharacterBody2D = null #Referencia para tomar al personaje
var vida_actual: int = 0

var monedas = preload("res://Escenas/Moneda.tscn") #Recargamos la escena de monedas para que sea más rápido cargar

func _ready() -> void:
	add_to_group("enemigos")
	vida_actual = vida_maxima

func _process(_delta: float) -> void:
	pass
