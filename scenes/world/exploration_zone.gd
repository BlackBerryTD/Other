extends "res://scenes/world/world_zone.gd"

const DISCOVERY_RADIUS := 3.2
@export var title_key: StringName
@export var ready_key: StringName
@export var observations: Dictionary[StringName, StringName] = {}

@onready var _note: Label = $HUD/Discovery
@onready var _note_timer: Timer = $DiscoveryTimer
var _landmarks: Dictionary[StringName, Label3D] = {}
var _message: StringName = &"HM_PREPARING"
var _pending_pick := false
var _screen_point := Vector2.ZERO
var _last_discovery: StringName


func _ready() -> void:
	super._ready()
	for marker: Label3D in $Landmarks.get_children():
		_landmarks[StringName(marker.text)] = marker
	wanderer.connect(&"arrived", _on_arrived)
	_note_timer.timeout.connect(func() -> void: _note.hide())
	_refresh_text()
	action_bar.show_notice(tr(title_key), 1.8)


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
				_cancel_walk()
			MOUSE_BUTTON_WHEEL_UP:
				camera.call(&"zoom_by", -1.5)
			MOUSE_BUTTON_WHEEL_DOWN:
				camera.call(&"zoom_by", 1.5)
	elif event is InputEventKey and event.pressed and not event.echo and event.physical_keycode == KEY_F:
		_switch_language()


func _on_hud_command(command: StringName) -> void:
	super._on_hud_command(command)
	if not travel_locked and command == &"cancel":
		_cancel_walk()


func _cancel_walk() -> void:
	_pending_pick = false
	wanderer.call(&"stop")
	_on_arrived()


func _on_manual_walk_started() -> void:
	_pending_pick = false
	super._on_manual_walk_started()


func _has_field_inventory() -> bool:
	return false


func _message_text(key: StringName) -> String:
	return tr(key)


func _physics_process(_delta: float) -> void:
	if travel_locked:
		_pending_pick = false
		return
	if _message == &"HM_PREPARING" and _navigation_ready():
		_set_message(ready_key)
	_check_discovery()
	if not _pending_pick:
		return
	_pending_pick = false
	_handle_exploration_pick(_pick(_screen_point, false, _interaction_mask()))


func _interaction_mask() -> int:
	return 0


func _handle_exploration_pick(hit: Dictionary) -> void:
	var collider := hit.get("collider") as Node3D
	var moved := false
	if collider is Passage:
		moved = _walk_to(collider.global_position)
	elif collider != null and collider.is_in_group(&"prototype_ground"):
		moved = _walk_to(hit.position)
	_set_message(&"HM_MOVING" if moved else &"HM_BLOCKED")


func _on_arrived() -> void:
	destination.hide()
	_set_message(ready_key)


func _set_message(key: StringName) -> void:
	var changed := _message != key
	_message = key
	_refresh_text()
	if changed and key != ready_key and key != &"HM_MOVING":
		action_bar.show_notice(_message_text(key))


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
	action_bar.show_exploration(false, _has_field_inventory())
	for key: StringName in _landmarks:
		_landmarks[key].visible = discovered_landmarks.has(key)
		_landmarks[key].text = tr(key)
	if not _last_discovery.is_empty():
		_note.text = (tr(&"HM_LANDMARK_DISCOVERED") % tr(_last_discovery)) + "\n" + tr(observations[_last_discovery])
