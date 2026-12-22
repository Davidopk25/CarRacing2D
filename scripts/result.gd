extends Control

const TRACK_SCENES: Array[String] = [
	"res://scene/Track1.tscn",
	"res://scene/Track2.tscn",
	"res://scene/Track3.tscn"
]

const TEXT_MAIN := Color("#F2F5FA")
const TEXT_MUTED := Color("#AAB4C3")
const ACCENT := Color("#F4B942")
const PANEL_COLOR := Color("#171D27")

func _ready() -> void:
	Global.load_user()
	_build_interface()
	
	Global.finish_race(int(Global.race_result.get("position", 99)))
	_build_interface()

	# прибавляем награду за гонку к общему счёту
	var reward: int = Global.race_result.get("total_reward", 0)
	if reward > 0:
		Global.total_money += reward
		Global.save_playtime()   # сразу сохраняем, чтобы не потерять

	_build_interface()

func _build_interface() -> void:
	var data: Dictionary = Global.race_result

	var background := ColorRect.new()
	background.color = Color("#0B1018")
	background.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(background)

	var center := CenterContainer.new()
	center.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(center)

	var content := VBoxContainer.new()
	content.custom_minimum_size = Vector2(980, 0)
	content.add_theme_constant_override("separation", 18)
	center.add_child(content)

	var heading := Label.new()
	heading.text = tr("title.result")
	heading.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	heading.add_theme_font_size_override("font_size", 28)
	heading.add_theme_color_override("font_color", TEXT_MAIN)
	content.add_child(heading)

	var position_label := Label.new()
	position_label.text = "%s %s" % [tr("your_pos.result"), str(data.get("position", "-"))]
	position_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	position_label.add_theme_font_size_override("font_size", 24)
	position_label.add_theme_color_override("font_color", ACCENT)
	content.add_child(position_label)

	var columns := HBoxContainer.new()
	columns.add_theme_constant_override("separation", 18)
	content.add_child(columns)

	var stats_panel := _make_panel(tr("track_stats.result"))
	stats_panel.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	columns.add_child(stats_panel)
	var stats_body: VBoxContainer = stats_panel.get_child(0) as VBoxContainer

	_add_row(stats_body, tr("track.result"), str(data.get("track_name", "—")))
	_add_row(stats_body, tr("total_time.result"), str(data.get("total_time", "—")))
	_add_row(stats_body, tr("fastest_lap.result"), str(data.get("fastest_lap", "—")))
	_add_row(stats_body, tr("position.result"), "%s / %s" % [
		str(data.get("position", "—")),
		str(int(data.get("opponent_count", 0)) + 1)
	])

	_add_subheading(stats_body, tr("opponents.result"))
	var opponents: Array = data.get("opponents", [])
	if opponents.is_empty():
		_add_row(stats_body, tr("bots.result"), tr("no_data.result"))
	else:
		for opponent in opponents:
			var bot_name: String = str(opponent.get("name", "Bot"))
			var bot_position: int = int(opponent.get("position", 0))
			_add_row(stats_body, bot_name, "%s %s" % [str(bot_position), tr("place.result")])

	var rewards_panel := _make_panel(tr("reward.result"))
	rewards_panel.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	columns.add_child(rewards_panel)
	var rewards_body: VBoxContainer = rewards_panel.get_child(0) as VBoxContainer

	_add_row(rewards_body, tr("base_reward.result"), "+%s" % str(data.get("base_reward", 0)))
	_add_row(rewards_body, tr("place_reward.result"), "+%s" % str(data.get("place_reward", 0)))
	var total_label := Label.new()
	total_label.text = "+%s %s" % [str(data.get("total_reward", 0)), tr("coins.result")]
	total_label.add_theme_font_size_override("font_size", 30)
	total_label.add_theme_color_override("font_color", ACCENT)
	rewards_body.add_child(total_label)

	_add_row(rewards_body, tr("completion_xp.result"), "+%s XP" % str(data.get("base_xp", 0)))
	_add_row(rewards_body, tr("placement_xp.result"), "+%s XP" % str(data.get("placement_xp", 0)))
	_add_row(rewards_body, tr("record_xp.result"), "+%s XP" % str(data.get("record_xp", 0)))
	var xp_label := Label.new()
	xp_label.text = "+%s XP" % str(data.get("total_xp", 0))
	xp_label.add_theme_font_size_override("font_size", 28)
	xp_label.add_theme_color_override("font_color", ACCENT)
	rewards_body.add_child(xp_label)
	
	var buttons := HBoxContainer.new()
	buttons.alignment = BoxContainer.ALIGNMENT_CENTER
	buttons.add_theme_constant_override("separation", 20)
	content.add_child(buttons)

	var menu_button := _make_button(tr("menu_btn.result"))
	menu_button.pressed.connect(_on_menu_pressed)
	buttons.add_child(menu_button)

	var retry_button := _make_button(tr("retry_btn.result"))
	retry_button.pressed.connect(_on_retry_pressed)
	buttons.add_child(retry_button)

func _make_panel(panel_title: String) -> PanelContainer:
	var panel := PanelContainer.new()
	panel.custom_minimum_size = Vector2(0, 400)
	var style := StyleBoxFlat.new()
	style.bg_color = PANEL_COLOR
	style.border_color = Color("#344052")
	style.set_border_width_all(1)
	style.set_corner_radius_all(12)
	style.content_margin_left = 22
	style.content_margin_right = 22
	style.content_margin_top = 20
	style.content_margin_bottom = 20
	panel.add_theme_stylebox_override("panel", style)

	var body := VBoxContainer.new()
	body.add_theme_constant_override("separation", 13)
	panel.add_child(body)

	var title := Label.new()
	title.text = panel_title
	title.add_theme_font_size_override("font_size", 21)
	title.add_theme_color_override("font_color", ACCENT)
	body.add_child(title)

	var separator := HSeparator.new()
	body.add_child(separator)
	return panel

func _add_subheading(parent: VBoxContainer, value: String) -> void:
	var label := Label.new()
	label.text = value
	label.add_theme_font_size_override("font_size", 17)
	label.add_theme_color_override("font_color", TEXT_MAIN)
	parent.add_child(label)

func _add_row(parent: VBoxContainer, caption: String, value: String) -> void:
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 12)
	parent.add_child(row)

	var left := Label.new()
	left.text = caption
	left.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	left.add_theme_color_override("font_color", TEXT_MAIN)
	left.add_theme_font_size_override("font_size", 16)
	row.add_child(left)

	var right := Label.new()
	right.text = value
	right.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	right.add_theme_color_override("font_color", TEXT_MAIN)
	right.add_theme_font_size_override("font_size", 16)
	row.add_child(right)

func _make_button(caption: String) -> Button:
	var button := Button.new()
	button.text = caption
	button.custom_minimum_size = Vector2(250, 54)
	button.add_theme_font_size_override("font_size", 17)
	var normal := StyleBoxFlat.new()
	normal.bg_color = Color("#263448")
	normal.set_corner_radius_all(8)
	normal.content_margin_left = 14
	normal.content_margin_right = 14
	button.add_theme_stylebox_override("normal", normal)
	var hover := StyleBoxFlat.new()
	hover.bg_color = Color("#3A506D")
	hover.set_corner_radius_all(8)
	button.add_theme_stylebox_override("hover", hover)
	return button

func _on_menu_pressed() -> void:
	get_tree().change_scene_to_file("res://scene/os_menu.tscn")

	# Global.add_race()
	# Global.add_win()


func _on_retry_pressed() -> void:
	var track_index: int = clampi(Global.selected_track_index, 0, TRACK_SCENES.size() - 1)
	Global.race_result.clear()
	get_tree().change_scene_to_file(TRACK_SCENES[track_index])
