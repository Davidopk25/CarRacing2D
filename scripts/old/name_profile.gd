extends LineEdit

const SAVE_PATH = "user://settings.cfg"

func _ready():
	text_changed.connect(_on_name_changed)
	_load_name()

func _on_name_changed(new_text: String) -> void:
	var config = ConfigFile.new()
	config.set_value("profile", "player_name", new_text)
	config.save(SAVE_PATH)

func _load_name():
	var config = ConfigFile.new()
	if config.load(SAVE_PATH) == OK:
		text = config.get_value("profile", "player_name", "")
