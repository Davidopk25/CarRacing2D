extends Label

func _ready():
	_update_stats()

func _update_stats():
	var config = ConfigFile.new()
	if config.load("user://settings.cfg") != OK:
		print("Не удалось загрузить конфиг")
		return

	var t = float(config.get_value("profile", "play_time_sec", 0.0))
	var hours = int(t / 3600)
	var minutes = int((int(t) % 3600) / 60.0)

	var races = config.get_value("profile", "races_count", 0)
	
	# этот Label — лейбл гонок
	#text = "Гонки: %d" % [races]
	get_parent().get_node("RacesLabel").text = "%d" % [races]
	# соседний лейбл времени ищем у родителя
	get_parent().get_node("PlayTimeLabel").text = "%d ч %d мин" % [hours, minutes]
	
	print("Stats updated: time=", t, " races=", races)
	
	#Вывод побед
	var wins = config.get_value("profile", "wins_count", 0)
	get_parent().get_node("WinsLabel").text = "%d" % [wins]
	
	var podium = config.get_value("profile", "podium_count", 0)
	get_parent().get_node("PodiumLabel").text = "%d" % [podium]

	var money = config.get_value("profile", "total_money", 0)  # <-- читаем общий заработок
	get_parent().get_node("MoneyLabel").text = "%d монет" % [money]  # <-- выводим деньги

	
	
