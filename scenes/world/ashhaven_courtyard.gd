extends "res://scenes/world/world_zone.gd"

const Grid := preload("res://scenes/world/tactical_grid.gd")
const Encounter := preload("res://scenes/combat/courtyard_encounter.gd")

@export var battle_title_key: StringName = &"HM_COURTYARD"
@export var exploration_hint_key: StringName = &"HM_CONTROLS"
@export var room_ready_key: StringName = &"HM_READY"
@export var victory_key: StringName = &"HM_BATTLE_WON"
@export var defeat_key: StringName = &"HM_BATTLE_LOST"

@onready var grid: Grid = $TacticalGrid
@onready var combat: Encounter = $Combat
@onready var title_label: Label = $HUD/Site/Title
@onready var status_label: Label = $HUD/Site/Status
@onready var help_label: Label = $HUD/Controls
@onready var selection_label: Label = $HUD/Selection
@onready var combat_label: Label = $HUD/Combat

var _requested_pick := false
var _pick_position := Vector2.ZERO
var _hovered: StaticBody3D
var _selected: StaticBody3D
var _status: StringName = &"HM_PREPARING"
var _requested_combat := false

func _ready() -> void:
	super._ready()
	_refresh_text()
	wanderer.connect(&"arrived", _on_arrived)
	combat.changed.connect(_on_combat_changed)
	combat.finished.connect(_on_combat_finished)

func _notification(what: int) -> void:
	if what == NOTIFICATION_TRANSLATION_CHANGED and is_node_ready():
		_refresh_text()

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed:
		match event.button_index:
			MOUSE_BUTTON_LEFT:
				_pick_position = event.position
				_requested_pick = true
			MOUSE_BUTTON_RIGHT:
				if combat.active:
					return
				_set_selected(null)
				wanderer.call(&"stop")
				destination.hide()
				_set_status(room_ready_key)
			MOUSE_BUTTON_WHEEL_UP:
				camera.call(&"zoom_by", -1.5)
			MOUSE_BUTTON_WHEEL_DOWN:
				camera.call(&"zoom_by", 1.5)
	elif event is InputEventKey and event.pressed and not event.echo:
		match event.physical_keycode:
			KEY_G:
				grid.toggle_lines()
			KEY_F:
				var locale := "en" if TranslationServer.get_locale().begins_with("ru") else "ru"
				TranslationServer.set_locale(locale)
			KEY_T:
				_requested_combat = not combat.active
			KEY_R:
				combat.guard()
			KEY_SPACE:
				combat.end_turn()

func _physics_process(_delta: float) -> void:
	if travel_locked:
		_requested_pick = false
		_requested_combat = false
		return
	if _status == &"HM_PREPARING" and _navigation_ready():
		_set_status(room_ready_key)

	if _requested_combat and _navigation_ready():
		_requested_combat = false
		if combat.begin(wanderer, get_world_3d().direct_space_state, region.get_navigation_map(), character_profile):
			_requested_pick = false
			destination.hide()
			_set_hovered(null)
			_set_selected(null)
		else:
			_set_status(&"HM_BATTLE_NO_SPACE")

	# Ray casts run in the physics step so they work with threaded physics.
	if combat.active:
		if _requested_pick:
			_requested_pick = false
			_handle_combat_pick(_pick(_pick_position, true))
		return

	var hit := _pick(get_viewport().get_mouse_position())
	_set_hovered(_selectable(hit))
	if _requested_pick:
		_requested_pick = false
		_handle_pick(_pick(_pick_position))

func _can_travel() -> bool:
	return super._can_travel() and not combat.active


func _handle_combat_pick(hit: Dictionary) -> void:
	if not combat.can_command() or hit.is_empty():
		return
	if hit.collider == combat.enemy_target:
		if not combat.attack():
			_set_status(&"HM_BATTLE_ATTACK_BLOCKED")
		return
	if not (hit.collider as CollisionObject3D).is_in_group(&"prototype_ground"):
		_set_status(&"HM_BATTLE_MOVE_BLOCKED")
		return
	var cell := Grid.world_to_cell(hit.position)
	if cell not in combat.reachable_cells():
		_set_status(&"HM_BATTLE_MOVE_BLOCKED")
		return
	combat.move_to(cell)


func _on_combat_changed() -> void:
	if combat.active:
		grid.show_combat(combat.reachable_cells(), combat.hero_cell, combat.enemy_cell, combat.can_attack())
		_set_status(&"HM_BATTLE_HERO_TURN" if combat.player_turn else &"HM_BATTLE_ENEMY_TURN")
	else:
		grid.clear_combat()
		_refresh_text()


func _on_combat_finished(won: bool) -> void:
	_set_status(victory_key if won else defeat_key)

func _selectable(hit: Dictionary) -> StaticBody3D:
	var body := hit.get("collider") as StaticBody3D
	if body != null and body.has_meta(&"selection_name"):
		return body
	return null

func _handle_pick(hit: Dictionary) -> void:
	var body := _selectable(hit)
	_set_selected(body)
	if body != null:
		return
	var collider := hit.get("collider") as Node3D
	var moved := false
	if collider is Passage:
		moved = _walk_to(collider.global_position)
	elif collider != null and collider.is_in_group(&"prototype_ground"):
		moved = _walk_to(hit.position)
	_set_status(&"HM_MOVING" if moved else &"HM_BLOCKED")

func _on_arrived() -> void:
	destination.hide()
	_set_status(room_ready_key)

func _set_hovered(body: StaticBody3D) -> void:
	if _hovered == body:
		return
	var previous := _hovered
	_hovered = body
	_update_highlight(previous)
	_update_highlight(_hovered)
	Input.set_default_cursor_shape(Input.CURSOR_POINTING_HAND if body != null else Input.CURSOR_ARROW)

func _set_selected(body: StaticBody3D) -> void:
	var previous := _selected
	_selected = body
	_update_highlight(previous)
	_update_highlight(_selected)
	_refresh_text()

func _update_highlight(body: StaticBody3D) -> void:
	if body != null:
		(body.get_node("Highlight") as Node3D).visible = body == _hovered or body == _selected

func _set_status(key: StringName) -> void:
	_status = key
	_refresh_text()

func _refresh_text() -> void:
	title_label.text = tr(battle_title_key)
	var opponent := tr(combat.enemy_name_key)
	status_label.text = tr(_status)
	if _status == &"HM_BATTLE_ENEMY_TURN":
		status_label.text = status_label.text % opponent
	help_label.text = tr(&"HM_BATTLE_CONTROLS" if combat.active else exploration_hint_key)
	selection_label.visible = _selected != null
	if _selected != null:
		selection_label.text = tr(_selected.get_meta(&"selection_name"))
	combat_label.visible = combat.round_number > 0
	if combat_label.visible:
		var summary := tr("HM_BATTLE_SUMMARY") % [combat.round_number, combat.hero_hp, combat.hero_max_hp, opponent, combat.enemy_hp, combat.enemy_max_hp]
		var initiative := tr("HM_BATTLE_INITIATIVE") % [combat.hero_initiative, opponent, combat.enemy_initiative]
		var turn := ""
		if combat.active and combat.player_turn:
			var action := tr("HM_BATTLE_AVAILABLE" if combat.action_available else "HM_BATTLE_SPENT")
			turn = tr("HM_BATTLE_RESOURCES") % [combat.movement_left, action]
		var lines := PackedStringArray([summary, initiative])
		if not turn.is_empty():
			lines.append(turn)
		var log := combat.log_text()
		if not log.is_empty():
			lines.append(log)
		combat_label.text = "\n".join(lines)

func _exit_tree() -> void:
	Input.set_default_cursor_shape(Input.CURSOR_ARROW)

