extends "res://scenes/world/ashhaven_courtyard.gd"

const LockedPassage := preload("res://scenes/world/observatory/observatory_passage.gd")

@onready var _sanctum: LockedPassage = $ToSanctum
@onready var _archive: LockedPassage = $ToArchive
var _armed := true


func _ready() -> void:
	super._ready()
	_sanctum.unlocked = observatory_progress.guardian_defeated
	_sanctum.blocked.connect(_on_door_blocked.bind(&"HM_OBSERVATORY_GUARD_LOCKED"))
	_archive.unlocked = observatory_progress.archive_open
	_archive.blocked.connect(_on_door_blocked.bind(&"HM_GUARD_ARCHIVE_LOCKED"))
	if observatory_progress.guardian_defeated:
		room_ready_key = &"HM_OBSERVATORY_GUARD_CLEAR"


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and event.physical_keycode == KEY_T:
		if observatory_progress.guardian_defeated or not _in_arena():
			return
	super._unhandled_input(event)


func _physics_process(delta: float) -> void:
	if not travel_locked and not combat.active and not observatory_progress.guardian_defeated:
		if not _in_arena():
			_armed = true
		elif _armed and _navigation_ready():
			_armed = false
			_requested_combat = true
	super._physics_process(delta)


func _in_arena() -> bool:
	return wanderer.position.x >= -5.0 and absf(wanderer.position.z) <= 4.25


func _on_combat_finished(won: bool) -> void:
	if won:
		observatory_progress.guardian_defeated = true
		_sanctum.unlocked = true
		room_ready_key = &"HM_OBSERVATORY_GUARD_CLEAR"
	super._on_combat_finished(won)


func _on_door_blocked(status_key: StringName) -> void:
	if not combat.active:
		wanderer.call(&"stop")
		destination.hide()
		_set_status(status_key)
