extends Node #Scrip global que manejara funciones globales del juego; puede ser llamado de cualquier lado como Gamemanager

var monedas: int = 0

func _ready() -> void:
	pass

func _process(_delta: float) -> void:
	pass

func sumar_monedas(monto: int): #Esta función luego tiene que manejar un HUD
	monedas += monto
