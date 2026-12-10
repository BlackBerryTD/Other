extends Control

const Profile := preload("res://core/character_profile.gd")
const TravelerModel := preload("res://art/traveler_model.gd")
const Dice := preload("res://core/rules/dice_rules.gd")
const JourneySave := preload("res://core/journey_save.gd")
const World := preload("res://scenes/world/overworld.gd")
const Overworld := preload("res://scenes/world/overworld.tscn")

@onready var _race_grid: GridContainer = %Races
@onready var _class_grid: GridContainer = %Classes
@onready var _description: Label = %Description
@onready var _caption: Label = %ModelCaption
@onready var _attributes: Label = %Attributes
@onready var _language: Button = %Language
@onready var _start: Button = %Start
@onready var _continue: Button = %ContinueJourney
@onready var _stage: TextureRect = %Stage
@onready var _portrait: SubViewport = %Stage/View
@onready var _turntable: Node3D = %Turntable

var _race: StringName = &"Human"
var _role: StringName = &"Fighter"
var _model: TravelerModel
var _checkpoint: Dictionary


func _ready() -> void:
	_add_choices(_race_grid, Profile.RACES, _race, true)
	_add_choices(_class_grid, Profile.CLASSES, _role, false)
	_language.pressed.connect(_switch_language)
	_start.pressed.connect(_start_journey)
	_checkpoint = JourneySave.read(World.ROUTES.keys())
	_continue.visible = not _checkpoint.is_empty()
	_continue.pressed.connect(_continue_journey)
	%RotateLeft.pressed.connect(_turntable.rotate_y.bind(-PI / 6.0))
	%RotateRight.pressed.connect(_turntable.rotate_y.bind(PI / 6.0))
	_stage.gui_input.connect(_rotate_model)
	_stage.texture = _portrait.get_texture()
	_stage.resized.connect(_resize_portrait)
	get_viewport().size_changed.connect(_resize_portrait)
	_resize_portrait.call_deferred()
	_update_preview()


func _resize_portrait() -> void:
	var scale_factor := get_window().get_stretch_transform().get_scale()
	_portrait.size = Vector2i((_stage.size * scale_factor).round()).max(Vector2i(2, 2))


func _notification(what: int) -> void:
	if what == NOTIFICATION_TRANSLATION_CHANGED and is_node_ready():
		_refresh_text()


func _add_choices(grid: GridContainer, keys: Array[StringName], selected: StringName, ancestry: bool) -> void:
	var group := ButtonGroup.new()
	for key in keys:
		var button := Button.new()
		button.name = key
		button.text = _label_for(key)
		button.custom_minimum_size = Vector2(0, 40)
		button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		button.toggle_mode = true
		button.button_group = group
		button.button_pressed = key == selected
		button.pressed.connect(_choose.bind(key, ancestry))
		grid.add_child(button)


func _choose(key: StringName, ancestry: bool) -> void:
	if ancestry:
		if _race == key:
			return
		_race = key
	else:
		if _role == key:
			return
		_role = key
	_update_preview()


func _update_preview() -> void:
	if _model != null:
		_turntable.remove_child(_model)
		_model.queue_free()
	_model = TravelerModel.new()
	_model.character_race = _race
	_model.character_role = _role
	_turntable.add_child(_model)
	_refresh_text()


func _refresh_text() -> void:
	var stats: Dictionary = Profile.STARTING_STATS[_role]
	_description.text = tr("HM_CREATOR_DESC_" + String(_role).to_upper())
	_caption.text = tr("HM_CREATOR_COMBINATION") % [tr(_label_for(_race)), tr(_label_for(_role))]
	_attributes.text = tr("HM_CREATOR_STATS") % [
		stats.hp, stats.armor, Dice.modifier(stats.ability) + Dice.proficiency(1),
	]
	var russian := TranslationServer.get_locale().begins_with("ru")
	_language.text = "EN" if russian else "RU"
	_language.tooltip_text = "English" if russian else "Русский"


func _label_for(key: StringName) -> String:
	return "HM_CREATOR_" + String(key).to_upper()


func _switch_language() -> void:
	var russian := TranslationServer.get_locale().begins_with("ru")
	TranslationServer.set_locale("en" if russian else "ru")


func _rotate_model(event: InputEvent) -> void:
	if event is InputEventMouseMotion and event.button_mask & MOUSE_BUTTON_MASK_LEFT:
		_turntable.rotate_y(event.relative.x * 0.014)
		_stage.accept_event()


func _start_journey() -> void:
	if _start.disabled:
		return
	_start.disabled = true
	_enter_world.call_deferred()


func _continue_journey() -> void:
	if _continue.disabled:
		return
	_continue.disabled = true
	_enter_world.call_deferred(_checkpoint)


func _enter_world(saved: Dictionary = {}) -> void:
	var world := Overworld.instantiate()
	if saved.is_empty():
		world.character_profile = Profile.new(_race, _role)
	else:
		world.character_profile = Profile.new(StringName(saved.race), StringName(saved.role))
		world.checkpoint = saved
	var result := get_tree().change_scene_to_node(world)
	if result != OK:
		world.free()
		_start.disabled = false
		_continue.disabled = false
		push_error("Could not start the journey: " + error_string(result))
