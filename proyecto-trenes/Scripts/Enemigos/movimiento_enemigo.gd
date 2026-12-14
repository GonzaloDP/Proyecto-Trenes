extends Node #Script creado para manejar el movimiento de los enemigos

@onready var mi_enemigo: CharacterBody2D = get_parent() #Referencia de quien lo está usando
@onready var navegacion: NavigationAgent2D = get_parent().get_node("Navegacion") #Referencia para utilizar la navigationagent2d del árbol
@onready var area_deteccion: Area2D = get_parent().get_node("AreaDeteccion") #Referencia del área 2d que usamos para detectar quien entra en el rango del área

var jugador_detectado: bool = false #Booleano para controlar el movimiento del enemigo dependiendo de si tomamos o no al player
var margen_alineacion: float = 8.0 #Este es el margen en píxeles que busca el enemigo para poder alinearse en el eje Y del personaje

func _ready() -> void:
	area_deteccion.body_entered.connect(_on_body_detected) #Señal que se activa cuando entra un player en el área
	area_deteccion.body_exited.connect(_on_body_exited) #Señal que se activa cuando sale un player del área

func _physics_process(_delta: float) -> void: #Esto maneja el movimiento
	if not jugador_detectado:
		mi_enemigo.velocity = Vector2.ZERO #Si no detecta a un player se detiene
		mi_enemigo.move_and_slide()
		return
	
	var jugador = mi_enemigo.personaje #Variable que minimiza el llamado del personaje
	var diferencia = jugador.global_position - mi_enemigo.global_position #Acá tomamos el número exacto que de distancia entre el personaje y el enemigo, en un Vector2
	
	if abs(diferencia.y) > margen_alineacion: #El ABS es un getter, nos devuelve el valor absoluto de un parametro númerico, sea int, float, vector, etc.. En este caso lo calculamos con los 8 píxeles del margen que le dimos anteriormente
		navegacion.target_position = Vector2(mi_enemigo.global_position.x, jugador.global_position.y) #Acá le damos al navigation una nueva posición, que en este caso es el X del enemigo, y el Y del jugador
	
	elif abs(diferencia.x) > mi_enemigo.distancia_ataque: #En este caso con el ABS, calculamos la distancia X de ambos cuerpos con la distancia de ataque del enemigo
		var posicion_objetivo = Vector2(jugador.global_position.x - signf(diferencia.x) * mi_enemigo.distancia_ataque, jugador.global_position.y) #El SIGN es una propiedad que nos devuelve únicamente -1.0 o 1.0, en este caso es un SIGNF que este nos devuelve siempre 0.0. Acá hacemos una formula para que nos devuelva la distancia de ataque que tiene el enemigo
		
		navegacion.target_position = posicion_objetivo #Le asignamos una nueva posición al navigation
	
	else:
		mi_enemigo.velocity = Vector2.ZERO
		mi_enemigo.move_and_slide()
		return
	
	if not navegacion.is_navigation_finished(): #Esto nos devuelve si el navigation terminó de moverse, sino, le da una nueva posición y un lugar hacia donde moverse con las variables debajo
		var siguiente_posicion = navegacion.get_next_path_position()
		var direccion = mi_enemigo.global_position.direction_to(siguiente_posicion)
		
		mi_enemigo.velocity = direccion * mi_enemigo.velocidad_movimiento
	
	else:
		mi_enemigo.velocity = Vector2.ZERO
	
	mi_enemigo.move_and_slide()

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
