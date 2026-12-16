extends Node #Script creado para manejar el movimiento de los enemigos

@onready var mi_enemigo: CharacterBody2D = get_parent() #Referencia de quien lo está usando
@onready var navegacion: NavigationAgent2D = get_parent().get_node("Navegacion") #Referencia para utilizar la navigationagent2d del árbol
@onready var area_deteccion: Area2D = get_parent().get_node("AreaDeteccion") #Referencia del área 2d que usamos para detectar quien entra en el rango del área

var jugador_detectado: bool = false #Booleano para controlar el movimiento del enemigo dependiendo de si tomamos o no al player
var alineado: bool = false

var margen_alineacion: float = 18.0 #Este es el margen en píxeles que busca el enemigo para poder alinearse en el eje Y del personaje
var margen_reajuste: float = 40.0
var desfase_y: float = 0.0

func _ready() -> void:
	area_deteccion.body_entered.connect(_on_body_detected) #Señal que se activa cuando entra un player en el área
	area_deteccion.body_exited.connect(_on_body_exited) #Señal que se activa cuando sale un player del área

func _physics_process(_delta: float) -> void: #Esto maneja el movimiento
	if not jugador_detectado:
		mi_enemigo.velocity = Vector2.ZERO #Si no detecta a un player se detiene
		alineado = false
		mi_enemigo.move_and_slide()
		return
	
	var jugador = mi_enemigo.personaje #Variable que minimiza el llamado del personaje
	var diferencia = jugador.global_position - mi_enemigo.global_position #Acá tomamos el número exacto que de distancia entre el personaje y el enemigo, en un Vector2
	
	if alineado and abs(diferencia.y - desfase_y) > margen_reajuste: #Esta condición revisa si el enemigo está alineado, si lo está, sólo busca la altura cuando el player se aleja bastante
		alineado = false
	
	if not alineado: #En esta condición se busca la alineación en la altura (eje Y)
		var objetivo_y = jugador.global_position.y + desfase_y
		
		navegacion.target_position = Vector2(mi_enemigo.global_position.x, objetivo_y)
		
		if abs(objetivo_y - mi_enemigo.global_position.y) <= margen_alineacion:
			alineado = true
	else: #En contrario a la anterior condición, esta busca alinearse en el eje X
		var objetivo_x = jugador.global_position.x - signf(diferencia.x) * mi_enemigo.distancia_ataque
		
		navegacion.target_position = Vector2(objetivo_x, jugador.global_position.y + desfase_y)
		
		if abs(diferencia.x) <= mi_enemigo.distancia_ataque:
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
		alineado = true
		
		desfase_y = randf_range(-10.0, 10.0) #Este método es para darle un rango de tolerancia entre -10.0 a 10.0. Para cada enemigo es diferente

func _on_body_exited(body: CharacterBody2D):
	if body != mi_enemigo.personaje:
		return #Si sale algo que no es el player se va del método
	
	if body == mi_enemigo.personaje:
		jugador_detectado = false #Si sale el player la variable cambia a false para detener el movimiento
		alineado = false
