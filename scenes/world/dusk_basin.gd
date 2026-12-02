extends "res://scenes/world/world_zone.gd"

const DISCOVERY_RADIUS := 3.2
const OBSERVATIONS := {
	&"HM_BASIN_STONE": &"HM_BASIN_STONE_NOTE",
	&"HM_BASIN_RUINS": &"HM_BASIN_RUINS_NOTE",
}

@onready var _title: Label = $HUD/Site/Title
@onready var _status: Label = $HUD/Site/Status
@onready var _progress: Label = $HUD/Site/Progress
@onready var _controls: Label = $HUD/Controls
@onready var _note: Label = $HUD/Discovery
@onready var _note_timer: Timer = $DiscoveryTimer
@onready var _landmarks: Dictionary[StringName, Label3D] = {
	&"HM_BASIN_STONE": $Landmarks/Stone,
	&"HM_BASIN_RUINS": $Landmarks/Ruins,
}

var _message: StringName = &"HM_PREPARING"
var _pending_pick := false
var _screen_point := Vector2.ZERO
var _last_discovery: StringName


func _ready() -> void:
	super._ready()
	wanderer.connect(&"arrived", _on_arrived)
	_note_timer.timeout.connect(func() -> void: _note.hide())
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
	_check_discovery()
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


func _check_discovery() -> void:
	for key: StringName in _landmarks:
		if discovered_landmarks.has(key):
			continue
		var offset := _landmarks[key].global_position - wanderer.global_position
		if Vector2(offset.x, offset.z).length_squared() <= DISCOVERY_RADIUS * DISCOVERY_RADIUS:
			discovered_landmarks[key] = true
			_last_discovery = key
			_note.show()
			_note_timer.start()
			_refresh_text()


func _refresh_text() -> void:
	_title.text = tr(&"HM_BASIN")
	_status.text = tr(_message)
	var found := 0
	for key: StringName in _landmarks:
		var known := discovered_landmarks.has(key)
		_landmarks[key].visible = known
		_landmarks[key].text = tr(key)
		if known:
			found += 1
	_progress.text = tr(&"HM_BASIN_DISCOVERIES") % [found, _landmarks.size()]
	_controls.text = tr(&"HM_BASIN_CONTROLS")
	if not _last_discovery.is_empty():
		_note.text = (tr(&"HM_LANDMARK_DISCOVERED") % tr(_last_discovery)) + "\n" + tr(OBSERVATIONS[_last_discovery])
