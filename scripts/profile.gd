extends Node

func _on_start_profile_pressed() -> void:
	get_tree().change_scene_to_file("res://scene/profile.tscn")
