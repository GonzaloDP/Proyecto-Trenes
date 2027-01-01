extends Node #Script creado para manejar el movimiento de los enemigos

@onready var mi_enemigo: CharacterBody2D = get_parent() #Referencia de quien lo está usando
@onready var navegacion: NavigationAgent2D = get_parent().get_node("Navegacion") #Referencia para utilizar la navigationagent2d del árbol
@onready var area_deteccion: Area2D = get_parent().get_node("AreaDeteccion") #Referencia del área 2d que usamos para detectar quien entra en el rango del área
@onready var area_golpe:Area2D = mi_enemigo.get_node("AreaGolpe")
@onready var ataque: Node = mi_enemigo.get_node("Ataque")
@onready var recibir_daño: Node = mi_enemigo.get_node("TomarDaño")

@export var velocidad_salida: float = 120.0 #Variable que controla la velocidad de salida en el spawn
@export var duracion_salida: float = 0.3 #Variable que indica cuanto dura el tiempo en que sale

var jugador_detectado: bool = false #Booleano para controlar el movimiento del enemigo dependiendo de si tomamos o no al player
var alineado: bool = false

var margen_alineacion: float = 5.0 #Este es el margen en píxeles que busca el enemigo para poder alinearse en el eje Y del personaje
var margen_reajuste: float = 5.0
var desfase_y: float = 0.0
var lado_ataque: float = 1.0
var margen_cambio_lado: float = 20.0
var margen_llegada: float = 5.0

var vista_enemigo: Vector2 = Vector2.RIGHT

var direccion_spawn: Vector2 = Vector2.ZERO
var tiempo_salida: float = 0.0

func _ready() -> void:
	area_deteccion.body_entered.connect(_on_body_detected) #Señal que se activa cuando entra un player en el área
	area_deteccion.body_exited.connect(_on_body_exited) #Señal que se activa cuando sale un player del área
	
	navegacion.target_desired_distance = margen_llegada
	
	await get_tree().physics_frame
	navegacion.target_position = mi_enemigo.personaje.global_position
	
	mirar_al_jugador()

func _physics_process(_delta: float) -> void: #Esto maneja el movimiento
	recibir_daño.aplicar_retroceso(_delta)
	
	if recibir_daño.en_retroceso:
		mi_enemigo.velocity = recibir_daño.retroceso_pendiente
		mi_enemigo.move_and_slide()
		return
	
	if tiempo_salida > 0.0:
		tiempo_salida -= _delta
		
		mi_enemigo.velocity = direccion_spawn * velocidad_salida
		mi_enemigo.move_and_slide()
		return
	
	if not jugador_detectado:
		mi_enemigo.velocity = Vector2.ZERO #Si no detecta a un player se detiene
		alineado = false
		mi_enemigo.velocity += recibir_daño.retroceso_pendiente
		mi_enemigo.move_and_slide()
		return
	
	var jugador = mi_enemigo.personaje #Variable que minimiza el llamado del personaje
	var diferencia = jugador.global_position - mi_enemigo.global_position #Acá tomamos el número exacto que de distancia entre el personaje y el enemigo, en un Vector2
	
	actualizar_lado_ataque(diferencia.x)
	
	var objetivo_y = jugador.global_position.y + desfase_y #Variable para calcula el lugar a dónde tiene que ir en Y
	var objetivo_x = jugador.global_position.x - lado_ataque * mi_enemigo.distancia_ataque #Esta variable hace una formula para que el enemigo siempre se coloque en derecha o iquierda del jugador y se detenga en la distancia que tiene de ataque
	
	var distancia_x = abs(mi_enemigo.global_position.x - objetivo_x)
	var distancia_y = abs(mi_enemigo.global_position.y - objetivo_y)
	
	if distancia_x <= margen_llegada and distancia_y <= margen_alineacion:
		mi_enemigo.velocity = Vector2.ZERO
		mirar_al_jugador()
		mi_enemigo.velocity += recibir_daño.retroceso_pendiente
		mi_enemigo.move_and_slide()
		
		ataque.hacer_ataque()
		return
	
	if alineado and abs(diferencia.y - desfase_y) > margen_reajuste:
		alineado = false
	
	if not alineado:
		navegacion.target_position = Vector2(objetivo_x, objetivo_y)
		
		if abs(objetivo_y - mi_enemigo.global_position.y) <= margen_alineacion:
			alineado = true
	else:
		navegacion.target_position = Vector2(objetivo_x, objetivo_y)
	
	if not navegacion.is_navigation_finished(): #Esto nos devuelve si el navigation terminó de moverse, sino, le da una nueva posición y un lugar hacia donde moverse con las variables debajo
		var siguiente_posicion = navegacion.get_next_path_position()
		var direccion = mi_enemigo.global_position.direction_to(siguiente_posicion)
		
		mi_enemigo.velocity = direccion * mi_enemigo.velocidad_movimiento
		
		mirar_al_jugador()
		#get_direction(direccion) #Este es otra función que quizás vuelva más adelante
	
	else:
		mi_enemigo.velocity = Vector2.ZERO
	
	mi_enemigo.velocity += recibir_daño.retroceso_pendiente
	mi_enemigo.move_and_slide()

func _on_body_detected(body: CharacterBody2D): #Método para actualizar la señal de cuando entra un cuerpo al área
	if body != mi_enemigo.personaje:
		return #Si entra algo que no es el player se va del método
	
	if body == mi_enemigo.personaje:
		jugador_detectado = true #Si entra el player la variable cambia a true para poder moverse a su dirección
		alineado = false
		
		desfase_y = randf_range(-10.0, 10.0) #Este método es para darle un rango de tolerancia entre -10.0 a 10.0. Para cada enemigo es diferente
	
	var diferencia_x = mi_enemigo.personaje.global_position.x - mi_enemigo.global_position.x #Esta variable nos da el calculo para sacar entre un número positivo y negativo entre las coordenadas X del personaje y el enemigo
	
	if abs(diferencia_x) > 1.0: #Si la diferencia es más de 1
		lado_ataque = signf(diferencia_x) #Lo tranforma en 1.0, normalizando la diferencia
	else:
		lado_ataque = [-1.0, 1.0].pick_random() #Si es menor a 1 toma un número random entre los que estan en corchetes y le indica a que la ubicarse

func _on_body_exited(body: CharacterBody2D):
	if body != mi_enemigo.personaje:
		return #Si sale algo que no es el player se va del método
	
	if body == mi_enemigo.personaje:
		jugador_detectado = false #Si sale el player la variable cambia a false para detener el movimiento
		alineado = false

func actualizar_lado_ataque(diferencia_x: float): #Esta función funciona para que el enemigo no se ponga idiota y no quira ir siempre para un sólo lado del pj xd
	if diferencia_x > margen_cambio_lado:
		lado_ataque = 1.0
	elif diferencia_x < -margen_cambio_lado:
		lado_ataque = -1.0

func mirar_al_jugador(): #Este bloque es para que el enemigo esté constantemente mirando al player (quizás más adelante se modifique dependiendo la IA que tenga le enemigo)
	var diferencia_x = mi_enemigo.personaje.global_position.x - mi_enemigo.global_position.x
	
	if diferencia_x > 0:
		vista_enemigo = Vector2.RIGHT
	elif  diferencia_x < 0:
		vista_enemigo = Vector2.LEFT
	
	area_golpe.position = vista_enemigo * mi_enemigo.distancia_ataque #Exportar variable de distancia de golpe del enemigo

func iniciar_salida(direccion: Vector2): #Acá esta la llamada
	direccion_spawn = direccion.normalized()
	tiempo_salida = duracion_salida
