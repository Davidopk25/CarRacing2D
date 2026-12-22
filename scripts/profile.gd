extends Control

var config

func _ready() -> void:
	Global._load_playtime()
	_update_stats()
	

func _on_close_pressed() -> void:
	Global.play_SOUND_Click()
	
	get_tree().change_scene_to_file("res://scene/os_menu.tscn")

func _update_stats():
	# Левел
	$BG_Img/username/Level_bar/Level.text = "lv " + str(Global.player_level)
	$BG_Img/username/Level_bar.max_value = Global.player_level * 250
	$BG_Img/username/Level_bar.value = Global.player_xp - Global.xp_spent
	
	#Время
	var t = float(Global.play_time_sec)
	var hours = int(t / 3600)
	var minutes = int((int(t) % 3600) / 60.0)
	$BG_Img/Achievements/Time_Player/PlayTimeLabel.text = str(hours, "h ", minutes, "m")
	
	#Гонки
	$BG_Img/Achievements/Reces_Player/RacesLabel.text = str(Global.races_count)
	
	
	###Вывод побед
	#var wins = config.get_value("profile", "wins_count", 0)
	#get_parent().get_node("WinsLabel").text = "%d" % [wins]
	$BG_Img/Achievements/Win_Rate/WinsLabel.text = str(Global.wins_count)
	
	#var podium = config.get_value("profile", "podium_count", 0)
	#get_parent().get_node("PodiumLabel").text = "%d" % [podium]
	$BG_Img/Achievements/Podium_Finiches/PodiumLabel.text = str(Global.podium_count) 
	
	#var money = config.get_value("profile", "total_money", 0)  # <-- читаем общий заработок
	#get_parent().get_node("MoneyLabel").text = "%d монет" % [money]  # <-- выводим деньги
	$BG_Img/Achievements/Total_Earnings/MoneyLabel.text = str(Global.total_money)




#_load_playtime() 
		#podium_count = config.get_value("profile", "podium_count", 0)
		#wins_count = config.get_value("profile", "wins_count", 0)  # <-- загружаем победы
		#best_lap_sec = float(config.get_value("profile", "best_lap_sec", 0.0)) # лучшее время круга
		#total_money = config.get_value("profile", "total_money", 0) # Заработок за всё время 
