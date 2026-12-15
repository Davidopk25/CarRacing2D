extends Control

signal confirmed
signal cancelled

<<<<<<< HEAD

=======
>>>>>>> origin/Alfa
func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS

	var yes_button = find_child("YesButton", true, false)
	var no_button = find_child("NoButton", true, false)

	if yes_button == null:
		push_error("Не найдена кнопка YesButton!")
		return

	if no_button == null:
		push_error("Не найдена кнопка NoButton!")
		return

	yes_button.pressed.connect(_on_yes_pressed)
	no_button.pressed.connect(_on_no_pressed)


func _on_yes_pressed() -> void:
<<<<<<< HEAD
	Global.play_SOUND_Click()
	
=======
>>>>>>> origin/Alfa
	confirmed.emit()
	get_parent().queue_free()


func _on_no_pressed() -> void:
<<<<<<< HEAD
	Global.play_SOUND_Click()
	
=======
>>>>>>> origin/Alfa
	cancelled.emit()
	get_parent().queue_free()
