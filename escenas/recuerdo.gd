extends Area3D

func _on_body_entered(body):
	# Preguntamos: "¿El objeto que me tocó sabe 'recoger recuerdos'?"
	if body.has_method("agregar_recuerdo"):
		body.agregar_recuerdo() # Le damos el recuerdo
		queue_free() # El recuerdo desaparece
