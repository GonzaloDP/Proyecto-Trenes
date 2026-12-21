extends Node

@onready var mi_enemigo: CharacterBody2D = get_parent()
@onready var area_de_golpe = mi_enemigo.get_node("AreaGolpe").get_child(0)

@export var daño_enemigo: float = 0.0 #Daño cambiable en el inspector
@export var duracion_ataque_enemigo: float = 0.0 #Lo que dura el golpe modificable en el inspector
@export var enfriamiento_ataque_enemigo: float = 0.0 #Enfriamiento, cada cuanto golpea el enemigo, modificable en el inspector

var atacando: bool = false
var puede_atacar: bool = true

var duracion_ataque: float
var enfriamiento_ataque: float

func _process(_delta: float) -> void:
	if atacando: #Lógica de timer para que el atque del enemigo tenga duración y un enfriamiento. Igual a la del personaje
		duracion_ataque -= _delta
		
		area_de_golpe.disabled = false
		
		if duracion_ataque <= 0.0:
			atacando = false
			area_de_golpe.disabled = true
			enfriamiento_ataque = enfriamiento_ataque_enemigo
		
	elif not puede_atacar:
		enfriamiento_ataque -= _delta
		
		if enfriamiento_ataque <= 0.0:
			puede_atacar = true

func hacer_ataque(): #Lógica que activa el ataque, es llamada dentro del movimiento del enemigo
	if not puede_atacar or atacando:
		return
	
	atacando = true
	puede_atacar = false
	
	duracion_ataque = duracion_ataque_enemigo
