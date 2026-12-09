extends Node #Script creado para controlar el movimiento de los posibles players.

@onready var personaje = get_parent().get_child(0) #Tomamos el nodo CharactherBody2D como referencia y lo llamamos player para controlar las variables de los personajes.

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	pass

func _physics_process(delta: float) -> void:
	var direction = Input.get_vector("izquierda","derecha","arriba","abajo")
	personaje.velocity = direction * personaje.velocidad_movimiento
	
	personaje.move_and_slide()
