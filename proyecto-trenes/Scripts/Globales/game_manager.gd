extends Node #Scrip global que manejara funciones globales del juego; puede ser llamado de cualquier lado como Gamemanager

var ronda = { #Esta es una variable que va a contener lo siguiente:
	1: {
		"seccion": 1, #Sección se utilizará para marcar en que ronda nos encontramos, dependiendo el nivel en el que está será la dificultad
		"enemigo": preload("res://Escenas/Enemigo.tscn"), #Acá tomamos las escenas que queremos instanciar
		"cantidad": 3 #Y esto decide cuantos enemigos spawnearan
	}
}

var personaje: CharacterBody2D = null

var camara: Camera2D

var nivel_actual: Node2D
var contenedor_enemigos: Node2D

#Estas variables son para controlar el nivel, cuando hay que terminar con la ronda
var enemigos_objetivo: int = 0
var enemigos_generados: int = 0
var enemigos_vivos: int = 0
var enemigos_derrotados: int = 0

var ronda_actual: int = 0
var monedas: int = 0

var ronda_activada: bool = false

func _ready() -> void:
	pass

func _process(_delta: float) -> void:
	if camara and personaje:
		seguir_personaje()

func sumar_monedas(monto: int): #Esta función luego tiene que manejar un HUD
	monedas += monto

func iniciar_partida(): 
	nivel_actual = get_tree().current_scene
	
	personaje = nivel_actual.get_node("Personaje")
	camara = nivel_actual.get_node("Camera2D")
	
	seguir_personaje()
	
	contenedor_enemigos = nivel_actual.get_node("Enemigos")

func seguir_personaje(): #Para controlar la cámara desde el gamemanager yluego poder moverla agustin a cualquier lado
	if camara == null or personaje == null:
		return
	
	camara.global_position = personaje.global_position

func activar_ronda(id_ronda: int): #Esta función controla cómo debe funcionar la ronda
	if ronda_activada:
		return
	if not ronda.has(id_ronda):
		return
	
	ronda_actual = id_ronda
	ronda_activada = true
	
	var configuracion = ronda[id_ronda]
	
	enemigos_objetivo = configuracion["cantidad"]
	enemigos_generados = 0
	enemigos_vivos = 0
	enemigos_derrotados = 0
	
	var puntos = nivel_actual.get_node("PuntosDeSpawn")
	
	var puntos_validos = []
	
	for punto in puntos.get_children():
		if punto.seccion == configuracion["seccion"]:
			puntos_validos.append(punto)
	
	if puntos_validos.is_empty():
		push_warning("No hay puntos usables")
		ronda_activada = false
		return
	
	for i in range(enemigos_objetivo):
		var punto = puntos_validos.pick_random()
		
		var enemigo = punto.generar_enemigos(configuracion["enemigo"], contenedor_enemigos)
		
		enemigo.derrotado.connect(_on_enemigo_derrotado)
		
		enemigos_derrotados += 1
		enemigos_vivos += 1

func _on_enemigo_derrotado():
	enemigos_vivos -= 1
	enemigos_derrotados += 1

func comprobar_fin_ronda():
		if enemigos_generados == enemigos_objetivo:
			if enemigos_vivos == 0:
				ronda_activada = false
