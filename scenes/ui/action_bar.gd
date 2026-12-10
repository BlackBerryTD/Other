extends VBoxContainer

signal command_requested(command: StringName)

const Fight := preload("res://scenes/combat/courtyard_encounter.gd")
const ATLAS := preload("res://art/ui/action_icons.png")
const EXPLORE := [
	[&"duel", "Enter", &"HM_UI_DUEL", 24], [&"supplies", "I", &"HM_UI_SUPPLIES", 13],
]
const HINTS := [
	[&"walk", "WASD", &"HM_UI_WALK", 15, false], [&"interact", "HM_UI_LMB", &"HM_UI_INTERACT", 14, false],
	[&"cancel", "HM_UI_RMB", &"HM_UI_CANCEL", 16], [&"zoom", "HM_UI_WHEEL", &"HM_UI_ZOOM", 17, false],
	[&"language", "F", &"HM_UI_LANGUAGE", 18], [&"save", "F5", &"HM_SAVE_SHORTCUT", 18],
]
const BATTLE := [
	[&"attack", "HM_UI_LMB", &"HM_UI_ATTACK", 0], [&"power", "HM_UI_RMB", &"HM_UI_POWER", 1],
	[&"aim", "Q", &"HM_UI_AIM", 6], [&"dash", "W", &"HM_UI_DASH", 7], [&"bandage", "E", &"HM_UI_BANDAGE", 8],
	[&"guard", "R", &"HM_UI_GUARD", 9], [&"hinder", "T", &"HM_UI_HINDER", 10],
	[&"tonic", "H", &"HM_UI_TONIC", 11], [&"end_turn", "HM_UI_SPACE", &"HM_UI_END", 12],
]
const HELP := [[&"help", "?", &"HM_UI_HELP", 19]]
const STRIKES := [&"attack", &"power", &"aim", &"hinder"]
const STRIKE_ICONS := {
	&"HM_ATTACK_MELEE": [0, 1, 6, 10], &"HM_ATTACK_BOW": [2, 3, 20, 21], &"HM_ATTACK_ARCANE_BOLT": [4, 5, 22, 23],
}
const GOLD := Color("#dcbc86")
const IVORY := Color("#e8dfcb")

var _tiles: Dictionary[StringName, Button] = {}
var _key_labels: Dictionary[StringName, Label] = {}
var _icons: Dictionary[StringName, TextureRect] = {}
var _textures: Dictionary[int, AtlasTexture] = {}
var _explore: HBoxContainer
var _hints: HBoxContainer
var _battle: HBoxContainer
var _info: HBoxContainer
var _hero_name: Label
var _foe_name: Label
var _hero_health: ProgressBar
var _foe_health: ProgressBar
var _turn: Label
var _battle_hint: Label
var _notice: Label
var _notice_timer: Timer
var _battle_mode := false
var _help_open := false
var _tonics := 0


func _ready() -> void:
	_notice = _label(GOLD, 14)
	add_child(_notice)
	_notice.hide()
	_notice_timer = Timer.new()
	_notice_timer.one_shot = true
	_notice_timer.timeout.connect(_notice.hide)
	add_child(_notice_timer)
	_info = _row(self, 15)
	var hero := _health_group(Color("#78a58a"))
	_hero_name = hero.get_child(0)
	_hero_health = hero.get_child(1)
	_turn = _label(Color("#a6adac"), 12)
	_turn.custom_minimum_size.x = 142
	_info.add_child(_turn)
	var foe := _health_group(Color("#ad7160"))
	_foe_name = foe.get_child(0)
	_foe_health = foe.get_child(1)
	_hints = _row(self, 5)
	_battle_hint = _label(IVORY, 13)
	add_child(_battle_hint)
	var controls := _row(self, 5)
	_explore = _row(controls, 5)
	_battle = _row(controls, 5)
	_build_tiles(_explore, EXPLORE)
	_build_tiles(_hints, HINTS)
	_build_tiles(_battle, BATTLE)
	_build_tiles(controls, HELP)
	_translate()
	show_exploration(false)


func _notification(what: int) -> void:
	if what == NOTIFICATION_TRANSLATION_CHANGED and is_node_ready():
		_translate()


func show_notice(message: String, seconds := 2.8) -> void:
	_notice.text = message
	_notice.show()
	_notice_timer.start(seconds)


func clear_notice() -> void:
	_notice_timer.stop()
	_notice.hide()


func toggle_help() -> void:
	_help_open = not _help_open
	_update_help()


func show_exploration(duel: bool, supplies := false) -> void:
	_set_mode(false)
	_tiles[&"duel"].visible = duel
	_tiles[&"supplies"].visible = supplies


func show_battle(combat: Fight, tonics: int) -> void:
	_set_mode(true)
	_hero_name.text = "%d/%d" % [combat.hero_hp, combat.hero_max_hp]
	_foe_name.text = "%s  %d/%d" % [tr(combat.enemy_name_key), combat.enemy_hp, combat.enemy_max_hp]
	_hero_health.max_value = combat.hero_max_hp
	_hero_health.value = combat.hero_hp
	_foe_health.max_value = combat.enemy_max_hp
	_foe_health.value = combat.enemy_hp
	_turn.text = tr(&"HM_UI_TURN") % [combat.movement_left, int(combat.action_available)] if combat.player_turn else tr(&"HM_UI_ENEMY_TURN")
	var available := combat.can_command() and combat.action_available
	var attack_icons: Array = STRIKE_ICONS[combat.hero_attack_key]
	for i in STRIKES.size():
		var id: StringName = STRIKES[i]
		_icons[id].texture = _texture(attack_icons[i])
		_enable(id, combat.can_attack())
	_enable(&"dash", available)
	_enable(&"guard", available)
	_enable(&"bandage", available and combat.can_bandage())
	_enable(&"tonic", available and tonics > 0 and combat.hero_hp < combat.hero_max_hp)
	_enable(&"end_turn", combat.can_command())
	_tonics = tonics
	_tiles[&"tonic"].visible = tonics > 0
	_tiles[&"tonic"].tooltip_text = tr(&"HM_UI_TONIC_COUNT") % tonics


func _set_mode(battle: bool) -> void:
	if _battle_mode != battle:
		_help_open = false
	_battle_mode = battle
	_explore.visible = not battle
	_battle.visible = battle
	_info.visible = battle
	_update_help()


func _update_help() -> void:
	_hints.visible = _help_open and not _battle_mode
	_battle_hint.visible = _help_open and _battle_mode


func _enable(id: StringName, enabled: bool) -> void:
	_tiles[id].disabled = not enabled
	_icons[id].modulate = Color.WHITE if enabled else Color(0.61, 0.63, 0.62)


func _row(parent: Control, gap: int) -> HBoxContainer:
	var row := HBoxContainer.new()
	row.alignment = BoxContainer.ALIGNMENT_CENTER
	row.mouse_filter = MOUSE_FILTER_IGNORE
	row.add_theme_constant_override("separation", gap)
	parent.add_child(row)
	return row


func _health_group(fill: Color) -> VBoxContainer:
	var column := VBoxContainer.new()
	column.mouse_filter = MOUSE_FILTER_IGNORE
	column.add_theme_constant_override("separation", 2)
	_info.add_child(column)
	column.add_child(_label(IVORY, 12))
	var bar := ProgressBar.new()
	bar.mouse_filter = MOUSE_FILTER_IGNORE
	bar.custom_minimum_size = Vector2(76, 3)
	bar.show_percentage = false
	bar.add_theme_stylebox_override("background", _style(Color("#253032"), Color("#253032")))
	bar.add_theme_stylebox_override("fill", _style(fill, fill))
	column.add_child(bar)
	return column


func _build_tiles(row: HBoxContainer, definitions: Array) -> void:
	for definition: Array in definitions:
		var id: StringName = definition[0]
		var tile := Button.new()
		tile.name = id
		tile.custom_minimum_size = Vector2(44, 44)
		tile.focus_mode = Control.FOCUS_NONE
		tile.add_theme_stylebox_override("normal", _style(Color("#152021"), Color("#53605c")))
		tile.add_theme_stylebox_override("hover", _style(Color("#263732"), GOLD))
		if id == &"help":
			tile.pressed.connect(toggle_help)
		elif definition.size() == 4 or definition[4]:
			tile.pressed.connect(command_requested.emit.bind(id))
		row.add_child(tile)
		var art := TextureRect.new()
		art.name = &"Illustration"
		art.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		art.mouse_filter = MOUSE_FILTER_IGNORE
		art.texture = _texture(definition[3])
		tile.add_child(art)
		art.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
		art.offset_left = 1.0
		art.offset_top = 1.0
		art.offset_right = -1.0
		art.offset_bottom = -1.0
		_icons[id] = art

		var badge := PanelContainer.new()
		badge.name = &"KeyBadge"
		badge.mouse_filter = MOUSE_FILTER_IGNORE
		var backing := _style(Color(0.035, 0.051, 0.056, 0.91), Color("#76684e"))
		backing.content_margin_left = 3.0
		backing.content_margin_right = 3.0
		backing.content_margin_top = 0.0
		backing.content_margin_bottom = 0.0
		badge.add_theme_stylebox_override("panel", backing)
		tile.add_child(badge)
		badge.set_anchors_and_offsets_preset(Control.PRESET_BOTTOM_RIGHT)
		badge.offset_left = -3.0
		badge.offset_top = -3.0
		badge.offset_right = -3.0
		badge.offset_bottom = -3.0
		badge.grow_horizontal = GROW_DIRECTION_BEGIN
		badge.grow_vertical = GROW_DIRECTION_BEGIN
		var cap := _label(GOLD, 8)
		cap.add_theme_constant_override("outline_size", 0)
		badge.add_child(cap)
		_key_labels[id] = cap
		_tiles[id] = tile


func _translate() -> void:
	for definition: Array in EXPLORE + HINTS + BATTLE + HELP:
		var id: StringName = definition[0]
		_key_labels[id].text = tr(definition[1])
		_tiles[id].tooltip_text = tr(definition[2])
	_tiles[&"tonic"].tooltip_text = tr(&"HM_UI_TONIC_COUNT") % _tonics
	_battle_hint.text = tr(&"HM_UI_BATTLE_HINT")


func _texture(index: int) -> AtlasTexture:
	if not _textures.has(index):
		var icon := AtlasTexture.new()
		icon.atlas = ATLAS
		@warning_ignore("integer_division")
		icon.region = Rect2(index % 5 * 96, index / 5 * 96, 96, 96)
		icon.filter_clip = true
		_textures[index] = icon
	return _textures[index]


func _label(tint: Color, font_size: int) -> Label:
	var label := Label.new()
	label.mouse_filter = MOUSE_FILTER_IGNORE
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	label.add_theme_color_override("font_color", tint)
	label.add_theme_color_override("font_outline_color", Color("#151b1c"))
	label.add_theme_constant_override("outline_size", 3)
	label.add_theme_font_size_override("font_size", font_size)
	return label


func _style(background: Color, border: Color) -> StyleBoxFlat:
	var style := StyleBoxFlat.new()
	style.bg_color = background
	style.border_color = border
	style.set_border_width_all(1)
	style.set_corner_radius_all(3)
	return style
