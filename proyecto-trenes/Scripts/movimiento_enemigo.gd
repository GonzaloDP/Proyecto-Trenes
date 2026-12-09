extends Node #Script creado para manejar el movimiento de los enemigos

@onready var mi_enemigo: CharacterBody2D = get_parent() #Referencia de quien lo está usando
@onready var navegacion: NavigationAgent2D = get_parent().get_node("Navegacion") #Referencia para utilizar la navigationagent2d del árbol
@onready var area_deteccion: Area2D = get_parent().get_node("AreaDeteccion") #Referencia del área 2d que usamos para detectar quien entra en el rango del área

var jugador_detectado: bool = false #Booleano para controlar el movimiento del enemigo dependiendo de si tomamos o no al player

func _ready() -> void:
	area_deteccion.body_entered.connect(_on_body_detected) #Señal que se activa cuando entra un player en el área
	area_deteccion.body_exited.connect(_on_body_exited) #Señal que se activa cuando sale un player del área

func _physics_process(_delta: float) -> void: #Esto maneja el movimiento
	if jugador_detectado == false:
		mi_enemigo.velocity = Vector2.ZERO #Si no detecta a un player se detiene
	
	if jugador_detectado:
		navegacion.target_position = mi_enemigo.personaje.position #Le damos a la navegación un punto, que en este caso es la posición actualizada del player
		mi_enemigo.velocity = mi_enemigo.position.direction_to(navegacion.get_next_path_position()) * mi_enemigo.velocidad_movimiento #Movemos al enemigo a la posición de la navegación
		
		var distancia = mi_enemigo.global_position.distance_to(mi_enemigo.personaje.global_position)
		
		if distancia <= mi_enemigo.distancia_ataque: #Este bloque es para que cuando llegue a la distancia de ataque se detenga, más adelante se colocorá el método que utiliza para atacar
			mi_enemigo.velocity = Vector2.ZERO
	
	mi_enemigo.move_and_slide() #Este método es para que se actualicen las físicas del enemigo

func _on_body_detected(body: CharacterBody2D): #Método para actualizar la señal de cuando entra un cuerpo al área
	if body != mi_enemigo.personaje:
		return #Si entra algo que no es el player se va del método
	
	if body == mi_enemigo.personaje:
		jugador_detectado = true #Si entra el player la variable cambia a true para poder moverse a su dirección

func _on_body_exited(body: CharacterBody2D):
	if body != mi_enemigo.personaje:
		return #Si sale algo que no es el player se va del método
	
	if body == mi_enemigo.personaje:
		jugador_detectado = false #Si sale el player la variable cambia a false para detener el movimiento
