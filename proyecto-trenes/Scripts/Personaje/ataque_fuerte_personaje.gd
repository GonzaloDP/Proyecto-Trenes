extends Node

@onready var mi_personaje: CharacterBody2D = get_parent() #Referencia a nuestro personaje
@onready var hacer_daño = mi_personaje.get_node("HacerDaño")

@export var daño_fuerte: float = 0.0 #Daño fuerte exportado. Más adelante servirá para crear una función para que los enemigos reciban la cantidad de daño según el ataque
@export var duracion_ataque_fuerte: float = 0.0 #Duracion del ataque exportada. Luego se modificará cuando tengamos las animaciones.
@export var enfriamiento_ataque_fuerte: float = 0.0 #Duración del cooldown para volver a atacar exportado. Quizás este se mantenga en un futuro.

var haciendo_golpe_fuerte: bool = false #Booleano que nos ayuda a no modificar código del golpe fuerte
var duracion_ataque: float
var enfriamiento_ataque: float

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("ataque fuerte") and mi_personaje.puede_atacar and haciendo_golpe_fuerte == false and mi_personaje.puede_moverse: #Apretamos el botón de golpe fuerte y modificamos sus variables
		hacer_daño.cambiar_daño(daño_fuerte) #Llamamos al método que cambia el daño
		mi_personaje.atacando = true
		mi_personaje.puede_atacar = false
		haciendo_golpe_fuerte = true
		mi_personaje.puede_moverse = false
		
		duracion_ataque = duracion_ataque_fuerte
		enfriamiento_ataque = enfriamiento_ataque_fuerte
		
		mi_personaje.colision_de_golpe.disabled = false
		
	if mi_personaje.atacando and haciendo_golpe_fuerte: #Lógica de timer que controla lo que dura el golpe
		duracion_ataque -= _delta
		mi_personaje.velocity = Vector2.ZERO
		
		if duracion_ataque <= 0.0 and haciendo_golpe_fuerte:
			mi_personaje.atacando = false
			mi_personaje.colision_de_golpe.disabled = true
			mi_personaje.puede_moverse = true
		
	if !mi_personaje.puede_atacar and !mi_personaje.atacando and haciendo_golpe_fuerte: #Lógica de timer que controla la duración del cooldown
		enfriamiento_ataque -= _delta
		
		if enfriamiento_ataque <= 0.0 and haciendo_golpe_fuerte:
			mi_personaje.puede_atacar = true
			haciendo_golpe_fuerte = false
