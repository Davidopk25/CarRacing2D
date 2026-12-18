extends Control
# Предзагружаем сцену настроек
var settings_scene = preload("res://scene/settings.tscn")

# Привязываем функции к кнопкам через код или через вкладку "Сигналы" в Godot
func _on_Play_pressed() -> void:
	Global.play_SOUND_Click()
	# Путь к вашей игровой сцене
	get_tree().change_scene_to_file("res://scene/os_menu.tscn") 
 
func _on_Start_Over_pressed() -> void:
	Global.play_SOUND_Click()
	# Игра сбрасывается до автоматических настроек
	Global.reset_for_newgame()
	get_tree().change_scene_to_file("res://scene/os_menu.tscn") 

func _on_Settings_pressed() -> void:
	Global.play_SOUND_Click()
	# Создаем экземпляр настроек
	var settings_instance = settings_scene.instantiate()
	# Добавляем поверх текущей сцены
	get_tree().current_scene.add_child(settings_instance)

func _on_Profile_pressed():
	var settings_instance = settings_scene.instantiate()
	get_tree().current_scene.add_child(settings_instance)

func _on_Exit_pressed() -> void:
	Global.play_SOUND_Click()
	# Выход из игры
	get_tree().quit()
