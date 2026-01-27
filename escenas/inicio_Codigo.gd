extends Node2D



func _on_jugar_pressed() -> void:
	get_tree().change_scene_to_file("res://escenas/personaje.tscn")


func _on_s_alir_pressed() -> void:
	get_tree().quit()
