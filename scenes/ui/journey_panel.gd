extends CanvasLayer

signal closed
signal page_requested(page: StringName)

const ATLAS := preload("res://art/ui/action_icons.png")
const GOLD := Color("#dcbc86")
const IVORY := Color("#e8dfcb")
const MUTED := Color("#9aaba7")
const WEAPONS := {&"Fighter": 0, &"Rogue": 1, &"Wizard": 4, &"Cleric": 9, &"Ranger": 2}

var _overlay: ColorRect
var _heading: Label
var _entries: VBoxContainer
var _scroll: ScrollContainer
var _journal: Button
var _inventory: Button
var mode: StringName


func _ready() -> void:
	layer = 8
	_overlay = ColorRect.new()
	_overlay.color = Color("#071011ce")
	add_child(_overlay)
	_overlay.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)

	var center := CenterContainer.new()
	_overlay.add_child(center)
	center.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	var frame := PanelContainer.new()
	frame.custom_minimum_size = Vector2(700, 515)
	var finish := StyleBoxFlat.new()
	finish.bg_color = Color("#162224")
	finish.border_color = Color("#76684e")
	finish.set_border_width_all(1)
	finish.set_corner_radius_all(8)
	finish.content_margin_left = 26
	finish.content_margin_right = 26
	finish.content_margin_top = 18
	finish.content_margin_bottom = 18
	frame.add_theme_stylebox_override(&"panel", finish)
	center.add_child(frame)

	var stack := VBoxContainer.new()
	stack.add_theme_constant_override(&"separation", 13)
	frame.add_child(stack)
	var tabs := HBoxContainer.new()
	tabs.add_theme_constant_override(&"separation", 9)
	stack.add_child(tabs)
	_journal = _button(tabs, "HM_PANEL_J", page_requested.emit.bind(&"journal"))
	_inventory = _button(tabs, "HM_PANEL_I", page_requested.emit.bind(&"inventory"))
	var spacer := Control.new()
	spacer.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	tabs.add_child(spacer)
	_button(tabs, "HM_PANEL_CLOSE", close)
	_heading = _label(GOLD, 29)
	stack.add_child(_heading)
	stack.add_child(HSeparator.new())
	_scroll = ScrollContainer.new()
	_scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	_scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
	stack.add_child(_scroll)
	_entries = VBoxContainer.new()
	_entries.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_entries.add_theme_constant_override(&"separation", 10)
	_scroll.add_child(_entries)
	_overlay.hide()



func close() -> void:
	_overlay.hide()
	mode = &""
	closed.emit()


func show_journal(quests: Array, notes: Dictionary) -> void:
	_open(&"journal", &"HM_PANEL_JOURNAL")
	_section(&"HM_QUEST_ACTIVE")
	for quest: Array in quests:
		if not quest[2]:
			_row(quest[0], quest[1])
	_section(&"HM_QUEST_COMPLETED")
	var any_complete := false
	for quest: Array in quests:
		if quest[2]:
			_row(quest[0], quest[1], -1, true)
			any_complete = true
	if not any_complete:
		_entries.add_child(_label(MUTED, 15, tr(&"HM_QUEST_NONE")))
	if not notes.is_empty():
		_section(&"HM_QUEST_NOTES")
		for title: StringName in notes:
			_row(title, notes[title])


func show_inventory(role: StringName, herbs: int, tonics: int) -> void:
	_open(&"inventory", &"HM_PANEL_INVENTORY")
	_section(&"HM_INV_EQUIPPED")
	_row(StringName("HM_INV_WEAPON_" + String(role).to_upper()), &"HM_INV_WEAPON_SLOT", WEAPONS[role])
	_row(StringName("HM_INV_ARMOR_" + String(role).to_upper()), &"HM_INV_ARMOR_SLOT", 9)
	_row(&"HM_INV_ROLL", &"HM_INV_ROLL_SLOT", 8)
	_section(&"HM_INV_SUPPLIES")
	_row(&"HM_FIELD_HERBS", &"HM_INV_HERB_DESC", 13, false, herbs)
	_row(&"HM_UI_TONIC", &"HM_INV_TONIC_DESC", 11, false, tonics)


func _open(page: StringName, title: StringName) -> void:
	mode = page
	_heading.text = tr(title)
	for child in _entries.get_children():
		_entries.remove_child(child)
		child.queue_free()
	_journal.disabled = page == &"journal"
	_inventory.disabled = page == &"inventory"
	_scroll.scroll_vertical = 0
	_overlay.show()


func _button(parent: Control, title: String, action: Callable) -> Button:
	var button := Button.new()
	button.text = title
	button.focus_mode = Control.FOCUS_NONE
	button.custom_minimum_size = Vector2(118, 32)
	button.pressed.connect(action)
	parent.add_child(button)
	return button


func _section(title: StringName) -> void:
	_entries.add_child(_label(GOLD, 16, tr(title)))


func _row(title: StringName, detail: StringName, icon := -1, completed := false, quantity := -1) -> void:
	var row := HBoxContainer.new()
	row.add_theme_constant_override(&"separation", 11)
	_entries.add_child(row)
	if icon >= 0:
		var picture := TextureRect.new()
		picture.custom_minimum_size = Vector2(44, 44)
		picture.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		var art := AtlasTexture.new()
		art.atlas = ATLAS
		art.region = Rect2((icon % 5) * 96, floori(icon / 5.0) * 96, 96, 96)
		art.filter_clip = true
		picture.texture = art
		row.add_child(picture)
	var words := VBoxContainer.new()
	words.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	row.add_child(words)
	var text := ("✓  " if completed else "") + tr(title)
	words.add_child(_label(IVORY, 17, text))
	var description := _label(MUTED, 14, tr(detail))
	description.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	words.add_child(description)
	if quantity >= 0:
		row.add_child(_label(GOLD, 18, "×%d" % quantity))


func _label(tint: Color, font_size: int, copy := "") -> Label:
	var label := Label.new()
	label.text = copy
	label.add_theme_color_override(&"font_color", tint)
	label.add_theme_font_size_override(&"font_size", font_size)
	return label
