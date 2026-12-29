extends Node #Scrip global que manejara funciones globales del juego; puede ser llamado de cualquier lado como Gamemanager

var escena_actual: Node2D
var personaje: CharacterBody2D = null
var camara: Camera2D
var enemigos_1 = preload("res://Escenas/Enemigo.tscn")
var monedas: int = 0

func _ready() -> void:
	pass

func _process(_delta: float) -> void:
	if camara and personaje:
		seguir_personaje()
	

func sumar_monedas(monto: int): #Esta función luego tiene que manejar un HUD
	monedas += monto

func spawnear_enemigos():
	pass

func iniciar_partida():
	escena_actual = get_tree().current_scene
	
	personaje = escena_actual.get_node("Personaje")
	camara = escena_actual.get_node("Camera2D")
	
	seguir_personaje()

func seguir_personaje():
	if camara == null or personaje == null:
		return
	
	camara.global_position = personaje.global_position
