extends Node #Script creado para controlar el movimiento de los posibles players.

@onready var personaje = get_parent() #Tomamos el nodo CharactherBody2D como referencia y lo llamamos player para controlar las variables de los personajes.
@onready var area_de_golpe = personaje.get_node("Ataques").get_child(0)
@onready var recibir_daño = personaje.get_node("TomarDaño")

var vista_personaje: Vector2 = Vector2.RIGHT

func _physics_process(_delta: float) -> void:
	recibir_daño.aplicar_retroceso(_delta)
	
	if recibir_daño.en_retroceso:
		personaje.velocity = recibir_daño.retroceso_pendiente
		personaje.move_and_slide()
		return
	
	if personaje.puede_moverse:
		var direction = Input.get_vector("izquierda","derecha","arriba","abajo")
		personaje.velocity = direction * personaje.velocidad_movimiento
		
		get_direction(direction)
	
	personaje.velocity += recibir_daño.retroceso_pendiente
	personaje.move_and_slide()

func get_direction(direction: Vector2): #Función para cambiar la dirección y posición del área de golpe
	if direction == Vector2.ZERO:
		return
	
	if direction.x > 0:
		vista_personaje = Vector2.RIGHT
	elif direction.x < 0:
		vista_personaje = Vector2.LEFT
	
	area_de_golpe.position = vista_personaje * 100
