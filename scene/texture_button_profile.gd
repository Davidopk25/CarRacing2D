extends TextureButton

const AVATARS = [
	"res://image/profile/John.jpeg",
	"res://image/profile/Elizabeth.jpeg"
]

const SAVE_PATH = "user://settings.cfg"

var current = 0

func _ready():
	_load_avatar()
	pressed.connect(_on_pressed)

func _on_pressed():
	current = (current + 1) % AVATARS.size()
	_apply_avatar()
	_save_avatar()

func _apply_avatar():
	texture_normal = load(AVATARS[current])

func _save_avatar():
	var config = ConfigFile.new()
	config.set_value("profile", "avatar_index", current)
	config.save(SAVE_PATH)

func _load_avatar():
	var config = ConfigFile.new()
	if config.load(SAVE_PATH) == OK:
		var saved = config.get_value("profile", "avatar_index", 0)
		if saved >= 0 and saved < AVATARS.size():
			current = saved
			_apply_avatar()
