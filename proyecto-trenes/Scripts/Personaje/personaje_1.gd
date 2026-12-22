extends CharacterBody2D
class_name Jugador #Se le agrega la clase Jugador a todos los personajes instanciados

@onready var area_de_golpe = get_parent().get_node("Personaje").get_node("Ataques") #Referencia al nodo area2d del árbol del personaje
@onready var colision_de_golpe = area_de_golpe.get_child(0) #Referencia al nodo CollisionShape2D del árbol del personaje
@onready var tomar_daño = get_node("TomarDaño")

@export var vida_maxima: int = 0 #Vida máxima con la que el pj comienza, en el inspector tienen que modificarlo.
@export var velocidad_movimiento: float = 0.0 #Velocidad con la que se mueve el personaje. Modifiquenlo dentro del inspector.

var puede_atacar: bool = true #Booleano que controla cuando el jugador puede atacar
var atacando: bool = false #Otro booleano que nos dice cuando el jugador está atacando
var puede_moverse: bool = true #Variable para manejar que cuando el personaje le pase algo se detenga

var vida_actual: int = 0

func _ready() -> void:
	add_to_group("player") #Apenas comienza el juego se crea y mete dentro del grupo de player.
	vida_actual = vida_maxima
