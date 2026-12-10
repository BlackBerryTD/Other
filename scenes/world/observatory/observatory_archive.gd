extends "res://scenes/world/exploration_zone.gd"

const LockedPassage := preload("res://scenes/world/observatory/observatory_passage.gd")
const ORDER: Array[StringName] = [&"Moon", &"Star", &"Sun"]
const REACH := 2.20

@onready var _exit: LockedPassage = $ToGuard
@onready var _seals: Node3D = $Seals
var _pending_seal: Area3D


func _ready() -> void:
	super._ready()
	_exit.unlocked = observatory_progress.archive_open
	_exit.blocked.connect(_on_door_blocked)
	if _exit.unlocked:
		ready_key = &"HM_ARCHIVE_OPEN"
	_update_seals()


func _cancel_walk() -> void:
	_pending_seal = null
	super._cancel_walk()


func _on_manual_walk_started() -> void:
	_pending_seal = null
	super._on_manual_walk_started()


func _interaction_mask() -> int:
	return 32


func _handle_exploration_pick(hit: Dictionary) -> void:
	_pending_seal = null
	var seal := hit.get("collider") as Area3D
	if seal == null or seal.get_parent() != _seals:
		super._handle_exploration_pick(hit)
		return
	if observatory_progress.archive_open:
		_set_message(&"HM_ARCHIVE_OPEN")
		return
	if _within_reach(seal):
		wanderer.call(&"stop")
		destination.hide()
		_activate(seal)
	elif _walk_to(seal.get_node("Approach").global_position):
		_pending_seal = seal
		_set_message(&"HM_MOVING")
	else:
		_set_message(&"HM_BLOCKED")


func _within_reach(seal: Area3D) -> bool:
	var gap := seal.global_position - wanderer.global_position
	return Vector2(gap.x, gap.z).length() <= REACH


func _on_arrived() -> void:
	super._on_arrived()
	var seal := _pending_seal
	_pending_seal = null
	if seal != null and _within_reach(seal):
		_activate(seal)


func _activate(seal: Area3D) -> void:
	if seal.name == ORDER[observatory_progress.archive_seals]:
		observatory_progress.archive_seals += 1
		if observatory_progress.archive_seals == ORDER.size():
			observatory_progress.archive_open = true
			_exit.unlocked = true
			ready_key = &"HM_ARCHIVE_OPEN"
			_set_message(&"HM_ARCHIVE_OPEN")
		else:
			_set_message(&"HM_ARCHIVE_CORRECT")
	else:
		observatory_progress.archive_seals = 0
		_set_message(&"HM_ARCHIVE_RESET")
	_update_seals()


func _on_door_blocked() -> void:
	wanderer.call(&"stop")
	destination.hide()
	_set_message(&"HM_ARCHIVE_LOCKED")


func _update_seals() -> void:
	for index in range(ORDER.size()):
		var sign := _seals.get_node(NodePath(ORDER[index])).get_node("Sign") as Label3D
		sign.modulate = Color("#99dfb5") if observatory_progress.archive_open or index < observatory_progress.archive_seals else Color("#edd6a6")


func _refresh_text() -> void:
	super._refresh_text()
	_note.show()
	_note.text = tr(&"HM_ARCHIVE_COUNT") % [ORDER.size() if observatory_progress.archive_open else observatory_progress.archive_seals, ORDER.size()]
	if not observatory_progress.archive_open:
		_note.text = tr(&"HM_ARCHIVE_CLUE") + "\n" + _note.text
	for seal in _seals.get_children():
		var sign := seal.get_node("Sign") as Label3D
		sign.text = tr(seal.get_meta(&"label_key"))
