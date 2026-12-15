extends Node
 
const SAVE_PATH = "user://settings.cfg"
const USER_PATH = "user://user.save"

const SELECTED_TRACK_PATH = "user://track.save"
const SELECTED_CAR_PATH = "user://selectcar.save"
const PRICES_PATH = "user://prices.save"
const CARS_PATH = "user://cars.save"

#Звуки
const SOUND_Click: AudioStream = preload("res://sounds/SoundClick.mp3")
const SOUND_Upgrate: AudioStream = preload("res://sounds/SoundUpgrate.mp3")
const SOUND_StartRace: AudioStream = preload("res://sounds/SoundStartRace.mp3")

var _player: AudioStreamPlayer = AudioStreamPlayer.new()


# Настройки по умолчанию
var volume_db: float = 0.0 # В децибелах
var language: String = "en"
var fps_enabled: bool = false

var player_gold: int = 0
var player_diamonds: int = 0
var player_xp: int = 0
var player_level: int = 1
var track_best_lap_times: Dictionary = {}

var selected_track_index: int = 0
var selected_car_index: int = 0
var all_cars = []
var all_prices = []
var race_result: Dictionary = {}
<<<<<<< HEAD

=======
>>>>>>> origin/Alfa

func _ready() -> void:
	load_settings()
	load_CARS()
<<<<<<< HEAD
	
	#проигрыватель
	add_child(_player)

# Проигрывание Звуков
func _play(sound: AudioStream) -> void:
	_player.stream = sound
	_player.play()

func play_SOUND_Click() -> void:
	_play(SOUND_Click)

func play_SOUND_Upgrate() -> void:
	_play(SOUND_Upgrate)
	
func play_SOUND_StartRace() -> void:
	_play(SOUND_StartRace)
=======
	_load_playtime()
	var f = FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	f.store_string("[profile]\n\nplay_time_sec=42.0\n")
	f.close()
	print("файл записан: ", FileAccess.file_exists(SAVE_PATH))
>>>>>>> origin/Alfa

# Загрузка настроек из файла
func load_settings() -> void:
	var config = ConfigFile.new()
	var err = config.load(SAVE_PATH)
	if err == OK:
		volume_db = config.get_value("settings", "volume", 0.5)
		language = config.get_value("settings", "language", get_system_default_lang())
		fps_enabled = config.get_value("settings", "fps", false)
	else:
		# Если файла нет — берем системный язык и дефолтную громкость
		language = get_system_default_lang()
		volume_db = get_system_device_volume()
	
	apply_settings()
 
# Сохранение настроек в файл (вызывается только при нажатии Save)
func save_settings(new_vol: float, new_lang: String, new_fps: bool) -> void:
	volume_db = new_vol
	language = new_lang
	fps_enabled = new_fps
	
	var config = ConfigFile.new()
	config.set_value("settings", "volume", volume_db)
	config.set_value("settings", "language", language)
	config.set_value("settings", "fps", fps_enabled)
	config.save(SAVE_PATH)
	
	apply_settings()
 
# Применение настроек в саму игру
func apply_settings() -> void:
	# Применяем громкость (Master шина)
	var bus_idx = AudioServer.get_bus_index("Master")
	AudioServer.set_bus_volume_db(bus_idx, volume_db)
	
	# Применяем язык
	TranslationServer.set_locale(language)
	
	# Флаг FPS (можно отлавливать в других скриптах или оверлее)
 
func get_system_default_lang() -> String:
	var sys_lang = OS.get_locale_language()
	return sys_lang if sys_lang in ["ru", "en"] else "en"
 
func get_system_device_volume() -> float:
	# Возвращает базовый уровень в дБ (по умолчанию 0 дБ, так как прямого доступа к микшеру ОС в Godot нет)
	return 0.0


func save_track():
	var file = FileAccess.open(SELECTED_TRACK_PATH, FileAccess.WRITE)
	if file:
		file.store_var(selected_track_index)
 
func load_track():
	if FileAccess.file_exists(SELECTED_TRACK_PATH):
		var file = FileAccess.open(SELECTED_TRACK_PATH, FileAccess.READ)
		if file:
			var loaded_value = file.get_var()
			# проверка так как файл повредился прошлый раз
			if loaded_value != null:
				selected_track_index = loaded_value
			else:
				selected_track_index = 0
		else:
			selected_track_index = 0


func save_car():
	var file = FileAccess.open(SELECTED_CAR_PATH, FileAccess.WRITE)
	if file:
		file.store_var(selected_car_index)

func load_car():
	if FileAccess.file_exists(SELECTED_CAR_PATH):
		var file = FileAccess.open(SELECTED_CAR_PATH, FileAccess.READ)
		if file:
			var loaded_value = file.get_var()
			
			if loaded_value != null:
				selected_car_index = loaded_value
			else:
				selected_car_index = 0
		else:
			selected_car_index = 0


func save_CARS():
	var file = FileAccess.open(CARS_PATH, FileAccess.WRITE)
	if file:
		file.store_var(all_cars)
		file.close()

func load_CARS():
	if FileAccess.file_exists(CARS_PATH):
		var file = FileAccess.open(CARS_PATH, FileAccess.READ)
		
		if file:
			if file.get_error() == OK:
				var loaded_data = file.get_var()
					
				if loaded_data is Array and loaded_data.size() > 0:
					all_cars = loaded_data
					
				else:
					fix_cars_stats()
			else:
				fix_cars_stats()
		else:
			fix_cars_stats()
	else:
		fix_cars_stats()

func fix_cars_stats():
	var file = FileAccess.open(CARS_PATH, FileAccess.WRITE)
	all_cars = [
		{
			"name": "Silvia",
			"islocked": false,
			"speed": {"stats": 320 , "lvl": 0},
			"acceleration": {"stats": 6.0 , "lvl": 0},
			"management": {"stats": 6.0 , "lvl": 0},
			"braking": {"stats": 5.5 , "lvl": 0}
		},
		{
			"name": "Porsche",
			"islocked": true,
			"speed": {"stats": 380 , "lvl": 0},
			"acceleration": {"stats": 7.2 , "lvl": 0},
			"management": {"stats": 7.0 , "lvl": 0},
			"braking": {"stats": 4.6 , "lvl": 0}
		},
		{
			"name": "Ferrari",
			"islocked": true,
			"speed": {"stats": 440 , "lvl": 0},
			"acceleration": {"stats": 8.5 , "lvl": 0},
			"management": {"stats": 8.2 , "lvl": 0},
			"braking": {"stats": 3.8 , "lvl": 0}
		}
		]
	file.store_var(all_cars)
	file.close()


func save_user():
	var file = ConfigFile.new()
	file.set_value("player", "money", player_gold)
	file.set_value("player", "diamonds", player_diamonds)
	file.set_value("player", "xp", player_xp)
	file.set_value("player", "level", player_level)
	file.set_value("player", "track_best_lap_times", track_best_lap_times)
	file.save(USER_PATH)

func load_user():
	var file = ConfigFile.new()
	file.load(USER_PATH)
	if file:
		if file.get_value("player", "money") != null:
			player_gold = file.get_value("player", "money")
		else:
			player_gold = 0
			
		if file.get_value("player", "diamonds") != null:
			player_diamonds = int(file.get_value("player", "diamonds"))
		else:
			player_diamonds = 0
		player_xp = int(file.get_value("player", "xp", 0))
		track_best_lap_times = file.get_value("player", "track_best_lap_times", {})
		player_level = _calculate_level(player_xp)
	else:
		player_gold = 0
		player_diamonds = 0
		player_xp = 0
		player_level = 1
		track_best_lap_times = {}

func _calculate_level(total_xp: int) -> int:
	var level: int = 1
	var xp_spent: int = 0
	while total_xp >= xp_spent + level * 250:
		xp_spent += level * 250
		level += 1
	return level

func add_player_xp(amount: int) -> void:
	player_xp += maxi(amount, 0)
	player_level = _calculate_level(player_xp)
	save_user()

func is_track_unlocked(track_index: int) -> bool:
	match track_index:
		0:
			return true
		1:
			return player_level >= 10
		2:
			return player_level >= 25
		_:
			return false


func save_prices():
	var file = FileAccess.open(PRICES_PATH, FileAccess.WRITE)
	if file:
		file.store_var(all_prices)
		file.close()

func load_prices():
	if FileAccess.file_exists(PRICES_PATH):
		var file = FileAccess.open(PRICES_PATH, FileAccess.READ)
		
		if file:
			if file.get_error() == OK:
				var loaded_data = file.get_var()
				
				if loaded_data is Array and loaded_data.size() > 0:
					all_prices = loaded_data
					
				else:
					fix_prices()
			else:
				fix_prices()
		else:
			fix_prices()
	else:
		fix_prices()

func fix_prices():
	var file = FileAccess.open(PRICES_PATH, FileAccess.WRITE)
	all_prices = [
	  {
		"name": "Silvia_prices", 
		"inflation": 1.35,
		"speed": {"upgrate": 12, "price": 1000},
		"acceleration": {"upgrate": 0.3, "price": 900},
		"management": {"upgrate": 0.3, "price": 800},
		"braking": {"upgrate": 0.15, "price": 850}
	  },
	  {
		"name": "Porsche_prices", 
		"inflation": 1.38,
		"speed": {"upgrate": 12, "price": 1500},
		"acceleration": {"upgrate": 0.25, "price": 1350},
		"management": {"upgrate": 0.25, "price": 1200},
		"braking": {"upgrate": 0.12, "price": 1275}
	  },
	  {
		"name": "Ferrari_prices", 
		"inflation": 1.42,
		"speed": {"upgrate": 14, "price": 2200},
		"acceleration": {"upgrate": 0.2, "price": 1980},
		"management": {"upgrate": 0.2, "price": 1760},
		"braking": {"upgrate": 0.1, "price": 1870}
	  }
	]
	file.store_var(all_prices)
	file.close()


func reset_for_newgame():
	DirAccess.remove_absolute(USER_PATH)
	DirAccess.remove_absolute(SELECTED_TRACK_PATH)
	DirAccess.remove_absolute(SELECTED_CAR_PATH)
	DirAccess.remove_absolute(PRICES_PATH)
	DirAccess.remove_absolute(CARS_PATH)
	
	
	
# Подсчёт времени игры
var play_time_sec: float = 0.0
var _since_save := 0.0
var wins_count: int = 0
var races_count: int = 0
var podium_count: int = 0
var best_lap_sec: float = 0.0  # 0 = рекорда ещё нет
var total_money: int = 0 # Общий заработок 

func _process(delta):
	play_time_sec += delta
	_since_save += delta
	if _since_save >= 60.0:
		_since_save = 0.0
		save_playtime()

func _notification(what):
	if what == NOTIFICATION_WM_CLOSE_REQUEST:
		save_playtime()

func add_race():
	races_count += 1
	save_playtime()  # сразу сохраняем, чтобы не потерять при вылете

# Вызывать ТОЛЬКО при победе
func add_win():
	wins_count += 1
	save_playtime()
	print("Победа! Всего побед: ", wins_count)

func save_playtime():
	var config = ConfigFile.new()
	config.load(SAVE_PATH)  # не затираем имя и аватар
	config.set_value("profile", "play_time_sec", play_time_sec)
	config.set_value("profile", "podium_count", podium_count)
	config.set_value("profile", "races_count", races_count)
	config.set_value("profile", "total_money", total_money) # сохранение заработка за всё время 
	config.set_value("profile", "wins_count", wins_count)  # <-- сохраняем победы
	config.set_value("profile", "best_lap_sec", best_lap_sec) # Лучшее время круга
	config.save(SAVE_PATH)
	

func _load_playtime():
	var config = ConfigFile.new()
	if config.load(SAVE_PATH) == OK:
		play_time_sec = config.get_value("profile", "play_time_sec", 0.0)
		races_count = config.get_value("profile", "races_count", 0)
		podium_count = config.get_value("profile", "podium_count", 0)
		wins_count = config.get_value("profile", "wins_count", 0)  # <-- загружаем победы
		best_lap_sec = float(config.get_value("profile", "best_lap_sec", 0.0)) # лучшее время круга
		total_money = config.get_value("profile", "total_money", 0) # Заработок за всё время 
		

# Вызывать в конце гонки, place — занятое место (1, 2, 3, 4...)
func finish_race(place: int):
	races_count += 1
	if place >= 1 and place <= 3:
		podium_count += 1
	if place == 1:
		wins_count += 1
	save_playtime()
	if place == 1:
		print("Победа! Побед всего: ", wins_count)
	elif place <= 3:
		print("Подиум! Место: ", place)
	print("Гонка завершена. Всего гонок: ", races_count)
	
# lap_sec — время нового круга в секундах
func submit_lap(lap_sec: float) -> bool:
	if lap_sec <= 0.0:
		return false
	if best_lap_sec <= 0.0 or lap_sec < best_lap_sec:
		best_lap_sec = lap_sec
		save_playtime()
		print("Новый рекорд круга! ", best_lap_sec, " сек")
		return true
	return false
