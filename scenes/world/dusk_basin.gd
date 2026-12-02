extends "res://scenes/world/world_zone.gd"

@onready var _title: Label = $HUD/Site/Title
@onready var _status: Label = $HUD/Site/Status
@onready var _controls: Label = $HUD/Controls

var _message: StringName = &"HM_PREPARING"
var _pending_pick := false
var _screen_point := Vector2.ZERO


func _ready() -> void:
	super._ready()
	wanderer.connect(&"arrived", _on_arrived)
	_refresh_text()


func _notification(what: int) -> void:
	if what == NOTIFICATION_TRANSLATION_CHANGED and is_node_ready():
		_refresh_text()


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed:
		match event.button_index:
			MOUSE_BUTTON_LEFT:
				_pending_pick = true
				_screen_point = event.position
			MOUSE_BUTTON_RIGHT:
				_pending_pick = false
				wanderer.call(&"stop")
				_on_arrived()
			MOUSE_BUTTON_WHEEL_UP:
				camera.call(&"zoom_by", -1.5)
			MOUSE_BUTTON_WHEEL_DOWN:
				camera.call(&"zoom_by", 1.5)
	elif event is InputEventKey and event.pressed and not event.echo and event.physical_keycode == KEY_F:
		TranslationServer.set_locale("en" if TranslationServer.get_locale().begins_with("ru") else "ru")


func _physics_process(_delta: float) -> void:
	if travel_locked:
		_pending_pick = false
		return
	if _message == &"HM_PREPARING" and _navigation_ready():
		_set_message(&"HM_BASIN_READY")
	if not _pending_pick:
		return
	_pending_pick = false
	var hit := _pick(_screen_point)
	var collider := hit.get("collider") as Node3D
	var moved := false
	if collider is Passage:
		moved = _walk_to(collider.global_position)
	elif collider != null and collider.is_in_group(&"prototype_ground"):
		moved = _walk_to(hit.position)
	_set_message(&"HM_MOVING" if moved else &"HM_BLOCKED")


func _on_arrived() -> void:
	destination.hide()
	_set_message(&"HM_BASIN_READY")


func _set_message(key: StringName) -> void:
	_message = key
	_refresh_text()


func _refresh_text() -> void:
	_title.text = tr(&"HM_BASIN")
	_status.text = tr(_message)
	_controls.text = tr(&"HM_BASIN_CONTROLS")
	$Landmarks/Stone.text = tr(&"HM_BASIN_STONE")
	$Landmarks/Ruins.text = tr(&"HM_BASIN_RUINS")
