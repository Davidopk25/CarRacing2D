extends Button




func _on_close_pressed() -> void:
	get_tree().change_scene_to_file("res://scene/os_menu.tscn")
