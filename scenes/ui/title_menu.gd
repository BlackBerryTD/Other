extends Control

const CREATOR := "res://scenes/characters/creator/character_creator.tscn"
const CONFIG := "user://settings.cfg"
const RESOLUTIONS := [Vector2i(1280, 720), Vector2i(1920, 1080), Vector2i(2560, 1440)]
@onready var _landing: VBoxContainer = %Landing
@onready var _options: VBoxContainer = %Options
@onready var _play: Button = %Play
@onready var _settings: Button = %Settings
@onready var _quit: Button = %Quit
@onready var _resolution: OptionButton = %Resolution
@onready var _fullscreen: CheckButton = %Fullscreen
@onready var _language: OptionButton = %Language
@onready var _volume: HSlider = %Volume
@onready var _back: Button = %Back

var _config := ConfigFile.new()


func _ready() -> void:
	for size: Vector2i in RESOLUTIONS:
		_resolution.add_item("%d × %d" % [size.x, size.y])
	_language.add_item("Русский")
	_language.add_item("English")
	_config.load(CONFIG)
	_language.select(0 if _config.get_value("game", "language", "ru") == "ru" else 1)
	_resolution.select(clampi(int(_config.get_value("display", "resolution", _default_resolution())), 0, RESOLUTIONS.size() - 1))
	_fullscreen.set_pressed_no_signal(bool(_config.get_value("display", "fullscreen", false)))
	_volume.set_value_no_signal(clampf(float(_config.get_value("audio", "volume", 80.0)), 0.0, 100.0))
	_apply()
	_play.pressed.connect(_start_game)
	_settings.pressed.connect(_show_settings)
	_quit.pressed.connect(get_tree().quit)
	_back.pressed.connect(_show_menu)
	_resolution.item_selected.connect(_change_setting)
	_language.item_selected.connect(_change_setting)
	_fullscreen.toggled.connect(_change_setting)
	_volume.value_changed.connect(_change_setting)
	_show_menu(false)


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed(&"ui_cancel") and _options.visible:
		_show_menu()
		get_viewport().set_input_as_handled()


func _start_game() -> void:
	var result := get_tree().change_scene_to_file(CREATOR)
	if result != OK:
		push_error("Could not load the character creator: " + error_string(result))


func _show_settings() -> void:
	_landing.hide()
	_options.show()
	_resolution.grab_focus()


func _show_menu(returning := true) -> void:
	_options.hide()
	_landing.show()
	(_settings if returning else _play).grab_focus()


func _default_resolution() -> int:
	if DisplayServer.get_name() == "headless":
		return 2
	var usable := DisplayServer.screen_get_usable_rect(get_window().current_screen).size
	for index in range(RESOLUTIONS.size() - 1, -1, -1):
		var size: Vector2i = RESOLUTIONS[index]
		if size.x <= usable.x and size.y <= usable.y:
			return index
	return 0


func _change_setting(_value: Variant) -> void:
	_apply()
	_config.set_value("display", "resolution", _resolution.selected)
	_config.set_value("display", "fullscreen", _fullscreen.button_pressed)
	_config.set_value("audio", "volume", _volume.value)
	_config.set_value("game", "language", TranslationServer.get_locale())
	var result := _config.save(CONFIG)
	if result != OK:
		push_warning("Could not save game settings: " + error_string(result))


func _apply() -> void:
	TranslationServer.set_locale("ru" if _language.selected == 0 else "en")
	var master := AudioServer.get_bus_index(&"Master")
	AudioServer.set_bus_volume_linear(master, _volume.value / 100.0)
	AudioServer.set_bus_mute(master, _volume.value == 0.0)
	if DisplayServer.get_name() == "headless":
		return
	var window := get_window()
	if _fullscreen.button_pressed:
		if window.mode != Window.MODE_FULLSCREEN:
			window.mode = Window.MODE_FULLSCREEN
	elif window.mode != Window.MODE_WINDOWED or window.size != RESOLUTIONS[_resolution.selected]:
		window.mode = Window.MODE_WINDOWED
		window.size = RESOLUTIONS[_resolution.selected]
		var usable := DisplayServer.screen_get_usable_rect(window.current_screen)
		window.position = usable.position + ((usable.size - window.size) / 2).max(Vector2i.ZERO)
