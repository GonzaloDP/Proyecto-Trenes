extends Marker2D

@export var seccion: int = 1
@export var direccion_salida: Vector2 = Vector2.RIGHT

func generar_enemigos(escena_enemigo: PackedScene, contenedor: Node2D): #Acá se generan los enemigos con la variable tomada en el llamado de la función
	var nuevo_enemigo = escena_enemigo.instantiate()
	
	agregar_enemigo.call_deferred(nuevo_enemigo, contenedor)
	
	nuevo_enemigo.get_node("Movimiento").iniciar_salida(direccion_salida) #Esta linea le dice al enemigo que se tiene que mover para delante del spawn
	
	return nuevo_enemigo

func agregar_enemigo(enemigo: Node2D, contenedor: Node2D):
	contenedor.add_child(enemigo)
	
	enemigo.global_position = global_position
