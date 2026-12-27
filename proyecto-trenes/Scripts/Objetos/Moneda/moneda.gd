extends Node
class_name Moneda

var valor: int = 1

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		
		GameManager.sumar_monedas(valor)
		
		queue_free()
