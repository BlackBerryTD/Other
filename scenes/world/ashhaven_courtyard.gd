extends "res://scenes/world/world_zone.gd"

const Grid := preload("res://scenes/world/tactical_grid.gd")
const Encounter := preload("res://scenes/combat/courtyard_encounter.gd")

@export var battle_title_key: StringName = &"HM_COURTYARD"
@export var room_ready_key: StringName = &"HM_READY"
@export var victory_key: StringName = &"HM_BATTLE_WON"
@export var defeat_key: StringName = &"HM_BATTLE_LOST"

@onready var grid: Grid = $TacticalGrid
@onready var combat: Encounter = $Combat

var _requested_pick := false
var _power_pick := false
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
	combat.strike_resolved.connect(_on_strike_resolved)

func _notification(what: int) -> void:
	if what == NOTIFICATION_TRANSLATION_CHANGED and is_node_ready():
		_refresh_text()

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed:
		match event.button_index:
			MOUSE_BUTTON_LEFT, MOUSE_BUTTON_RIGHT:
				if event.button_index == MOUSE_BUTTON_RIGHT and not combat.active:
					_on_hud_command(&"cancel")
				else:
					_pick_position = event.position
					_power_pick = event.button_index == MOUSE_BUTTON_RIGHT
					_requested_pick = true
			MOUSE_BUTTON_WHEEL_UP: camera.call(&"zoom_by", -1.5)
			MOUSE_BUTTON_WHEEL_DOWN: camera.call(&"zoom_by", 1.5)
	elif event is InputEventKey and event.pressed:
		var steps := {KEY_W: Vector2i.UP, KEY_A: Vector2i.LEFT, KEY_S: Vector2i.DOWN, KEY_D: Vector2i.RIGHT}
		if combat.active and event.shift_pressed and steps.has(event.physical_keycode):
			combat.step(steps[event.physical_keycode])
			return
		if event.echo:
			return
		if event.physical_keycode == KEY_G:
			grid.toggle_lines()
			return
		var commands := {KEY_ENTER: &"duel", KEY_Q: &"aim", KEY_W: &"dash", KEY_E: &"bandage",
			KEY_R: &"guard", KEY_T: &"hinder", KEY_H: &"tonic", KEY_SPACE: &"end_turn", KEY_F: &"language"}
		if commands.has(event.physical_keycode):
			_on_hud_command(commands[event.physical_keycode])


func _on_hud_command(command: StringName) -> void:
	if travel_locked:
		return
	super._on_hud_command(command)
	match command:
		&"cancel":
			if not combat.active:
				_requested_pick = false
				_set_selected(null)
				wanderer.call(&"stop")
				destination.hide()
		&"duel":
			if _can_start_duel():
				_requested_combat = true
		&"attack": _try_attack(Encounter.Strike.NORMAL)
		&"power": _try_attack(Encounter.Strike.POWER)
		&"aim": _try_attack(Encounter.Strike.AIMED)
		&"dash": combat.dash()
		&"bandage": combat.bandage()
		&"guard": combat.guard()
		&"hinder": _try_attack(Encounter.Strike.HINDERING)
		&"tonic":
			if combat.can_command() and combat.action_available and field_supplies.tonics > 0 and combat.hero_hp < combat.hero_max_hp:
				field_supplies.tonics -= 1
				combat.heal(6)
		&"end_turn": combat.end_turn()


func _try_attack(style: Encounter.Strike) -> void:
	if combat.can_command() and not combat.attack(style):
		_set_status(&"HM_BATTLE_ATTACK_BLOCKED")


func _duel_available() -> bool:
	return true


func _can_start_duel() -> bool:
	return not combat.active and _duel_available()


func _on_manual_walk_started() -> void:
	_requested_pick = false
	super._on_manual_walk_started()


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
			action_bar.clear_notice()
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
		_try_attack(Encounter.Strike.POWER if _power_pick else Encounter.Strike.NORMAL)
		return
	if _power_pick:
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
	if won and victory_key == &"HM_BATTLE_WON":
		field_supplies.shade_won = true
	_set_status(victory_key if won else defeat_key)

func _on_strike_resolved(by_hero: bool, hit: bool, damage: int) -> void:
	if by_hero:
		action_bar.show_notice(tr(&"HM_UI_HIT") % damage if hit else tr(&"HM_UI_MISS"), 1.5)


func _selectable(hit: Dictionary) -> StaticBody3D:
	var body := hit.get("collider") as StaticBody3D
	if body != null and body.has_meta(&"selection_name"):
		return body
	return null

func _handle_pick(hit: Dictionary) -> void:
	var body := _selectable(hit)
	_set_selected(body)
	if body != null:
		action_bar.show_notice(tr(body.get_meta(&"selection_name")), 1.8)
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
	if key not in [room_ready_key, &"HM_MOVING", &"HM_BATTLE_HERO_TURN", &"HM_BATTLE_ENEMY_TURN"]:
		action_bar.show_notice(tr(key))


func _refresh_text() -> void:
	if combat.active:
		action_bar.show_battle(combat, field_supplies.tonics)
	else:
		action_bar.show_exploration()


func _exit_tree() -> void:
	Input.set_default_cursor_shape(Input.CURSOR_ARROW)

