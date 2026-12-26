extends TextureButton




func _on_mouse_entered() -> void:
	self_modulate = Color(0.518, 0.0, 0.0, 0.751)


func _on_mouse_exited() -> void:
	self_modulate = Color.RED
