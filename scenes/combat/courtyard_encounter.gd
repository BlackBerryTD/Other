extends Node

signal changed
signal finished(won: bool)

const Board := preload("res://scenes/combat/combat_board.gd")
const Grid := preload("res://scenes/world/tactical_grid.gd")
const Dice := preload("res://core/rules/dice_rules.gd")
const CharacterProfile := preload("res://core/character_profile.gd")

const MOVE_LIMIT := 6
const HERO_MAX_HP := 20
const ENEMY_MAX_HP := 15

@export var enemy_name_key: StringName = &"HM_BREAKWATER_SHADE"
@export var enemy_max_hp := ENEMY_MAX_HP
@export var enemy_armor := 14
@export var enemy_attack_bonus := 3
@export var preferred_spawn: Marker3D

@onready var _enemy: Node3D = $BreakwaterShade
@onready var enemy_target: Area3D = $BreakwaterShade/Target

var active := false
var player_turn := false
var busy := false
var action_available := false
var movement_left := 0
var hero_hp := HERO_MAX_HP
var hero_max_hp := HERO_MAX_HP
var enemy_hp := ENEMY_MAX_HP
var round_number := 0
var hero_initiative := 0
var enemy_initiative := 0
var hero_cell := Board.INVALID
var enemy_cell := Board.INVALID

var _hero: CharacterBody3D
var _hero_armor := 12
var _hero_ability := 16
var _hero_die := 8
var _entry_position := Vector3.ZERO
var _board := Board.new()
var _rng := RandomNumberGenerator.new()
var _guarding := false
var _hero_first := true
var _paths: Dictionary = {}
var _log: Array[Dictionary] = []


func begin(hero: CharacterBody3D, space: PhysicsDirectSpaceState3D, map: RID, profile: CharacterProfile = null) -> bool:
	if active:
		return false
	_board.build(space, map)
	var start := _board.closest_cell(hero.global_position)
	if start == Board.INVALID:
		return false

	var spawn := _enemy_spawn(start)
	if spawn == Board.INVALID:
		return false

	_hero = hero
	_entry_position = hero.global_position
	_hero.call(&"stop")
	_hero.velocity = Vector3.ZERO
	_hero.set_physics_process(false)
	hero_cell = start
	enemy_cell = spawn
	_hero.global_position = Grid.cell_center(hero_cell)
	_enemy.global_position = Grid.cell_center(enemy_cell)
	_enemy.show()
	_hero.get_node("Visuals").set_combat_pose(true)
	_enemy.get_node("Visuals").set_combat_pose(true)
	_face_opponents()
	var stats := profile.combat_stats() if profile != null else {}
	hero_max_hp = stats.get("hp", HERO_MAX_HP)
	_hero_armor = stats.get("armor", 12)
	_hero_ability = stats.get("ability", 16)
	_hero_die = stats.get("die", 8)
	hero_hp = hero_max_hp
	enemy_hp = enemy_max_hp
	round_number = 1
	_guarding = false
	_log.clear()
	hero_initiative = Dice.d20(_rng) + Dice.modifier(stats.get("dexterity", 14))
	enemy_initiative = Dice.d20(_rng) + Dice.modifier(12)
	_hero_first = hero_initiative >= enemy_initiative
	active = true
	_start_turn(_hero_first)
	return true


func _enemy_spawn(start: Vector2i) -> Vector2i:
	if preferred_spawn != null:
		var preferred := _board.closest_cell(preferred_spawn.global_position)
		if preferred != start and _board.reachable(start, Board.INVALID, Grid.COLUMNS * Grid.ROWS).has(preferred):
			return preferred

	var paths := _board.reachable(start, Board.INVALID, 4)
	var farthest := Board.INVALID
	var distance := 1
	for cell: Vector2i in paths:
		var path: Array = paths[cell]
		if path.size() > distance:
			farthest = cell
			distance = path.size()
	return farthest


func move_to(cell: Vector2i) -> void:
	if not can_command() or not _paths.has(cell) or cell == hero_cell:
		return
	var path: Array = _paths[cell]
	movement_left -= path.size()
	hero_cell = cell
	await _animate_path(_hero, path)
	_refresh_paths()
	changed.emit()


func attack() -> bool:
	if not can_command() or not action_available or not _board.adjacent(hero_cell, enemy_cell):
		return false
	action_available = false
	_strike(true)
	return true


func guard() -> void:
	if not can_command() or not action_available:
		return
	action_available = false
	_guarding = true
	_hero.get_node("Visuals").play_pose(&"guard")
	_record(&"HM_BATTLE_GUARDED")
	changed.emit()


func end_turn() -> void:
	if can_command():
		_next_turn()


func can_command() -> bool:
	return active and player_turn and not busy


func reachable_cells() -> Array:
	return _paths.keys() if can_command() else []


func can_attack() -> bool:
	return can_command() and action_available and _board.adjacent(hero_cell, enemy_cell)


func log_text() -> String:
	var lines := PackedStringArray()
	for entry in _log:
		var line := tr(entry.key)
		var values: Array = entry.values.duplicate()
		if entry.key in [&"HM_BATTLE_ENEMY_HIT", &"HM_BATTLE_ENEMY_MISS"]:
			values.push_front(tr(enemy_name_key))
		lines.append(line if values.is_empty() else line % values)
	return "\n".join(lines)


func _start_turn(for_player: bool) -> void:
	player_turn = for_player
	if player_turn:
		_guarding = false
		action_available = true
		movement_left = MOVE_LIMIT
		_refresh_paths()
		changed.emit()
	else:
		action_available = false
		movement_left = 0
		_paths.clear()
		changed.emit()
		_enemy_turn()


func _next_turn() -> void:
	var next_is_player := not player_turn
	if next_is_player == _hero_first:
		round_number += 1
	_start_turn(next_is_player)


func _enemy_turn() -> void:
	# Leave the opponent's turn on screen long enough to read even at melee range.
	await get_tree().create_timer(0.35).timeout
	if not _board.adjacent(enemy_cell, hero_cell):
		var path := _board.approach(enemy_cell, hero_cell).slice(0, MOVE_LIMIT)
		if not path.is_empty():
			enemy_cell = path[-1]
			await _animate_path(_enemy, path)
	if _board.adjacent(enemy_cell, hero_cell):
		_strike(false)
	if active:
		await get_tree().create_timer(0.45).timeout
		_next_turn()


func _animate_path(actor: Node3D, path: Array) -> void:
	busy = true
	changed.emit()
	var tween := create_tween().set_process_mode(Tween.TWEEN_PROCESS_PHYSICS)
	var from := actor.global_position
	for cell: Vector2i in path:
		var step := Grid.cell_center(cell)
		tween.tween_callback(_face.bind(actor, step - from))
		tween.tween_property(actor, "global_position", step, 0.13)
		from = step
	await tween.finished
	_face_opponents()
	busy = false


func _face_opponents() -> void:
	var offset := _enemy.global_position - _hero.global_position
	_face(_hero, offset)
	_face(_enemy, -offset)


func _face(actor: Node3D, direction: Vector3) -> void:
	var model := actor.get_node("Visuals") as Node3D
	model.rotation.y = atan2(-direction.x, -direction.z)


func _refresh_paths() -> void:
	_paths = _board.reachable(hero_cell, enemy_cell, movement_left)
	_paths.erase(hero_cell)


func _strike(by_hero: bool) -> void:
	var attacker: Node3D = _hero if by_hero else _enemy
	var defender: Node3D = _enemy if by_hero else _hero
	_face_opponents()
	attacker.get_node("Visuals").play_pose(&"attack")
	var disadvantage := not by_hero and _guarding
	var raw := Dice.d20(_rng, Dice.Mode.DISADVANTAGE if disadvantage else Dice.Mode.NORMAL)
	var bonus := Dice.modifier(_hero_ability) + Dice.proficiency(1) if by_hero else enemy_attack_bonus
	var armor := enemy_armor if by_hero else _hero_armor
	if Dice.attack_hits(raw, bonus, armor):
		defender.get_node("Visuals").play_pose(&"hit")
		var critical := raw == 20
		var damage := Dice.roll_damage(_rng, 1, _hero_die if by_hero else 6, Dice.modifier(_hero_ability) if by_hero else 1, critical)
		if by_hero:
			enemy_hp = maxi(0, enemy_hp - damage)
		else:
			hero_hp = maxi(0, hero_hp - damage)
		var strike_key := &"HM_BATTLE_HERO_HIT" if by_hero else &"HM_BATTLE_ENEMY_HIT"
		_record(strike_key, [raw, bonus, armor, damage])
		if critical:
			_record(&"HM_BATTLE_CRITICAL")
	else:
		var miss_key := &"HM_BATTLE_HERO_MISS" if by_hero else &"HM_BATTLE_ENEMY_MISS"
		_record(miss_key, [raw, bonus, armor])

	if enemy_hp == 0 or hero_hp == 0:
		_finish(enemy_hp == 0)
	else:
		changed.emit()


func _record(key: StringName, values: Array = []) -> void:
	_log.append({"key": key, "values": values})
	if _log.size() > 3:
		_log.pop_front()


func _finish(won: bool) -> void:
	active = false
	busy = false
	action_available = false
	movement_left = 0
	_paths.clear()
	_enemy.hide()
	_hero.get_node("Visuals").set_combat_pose(false)
	_enemy.get_node("Visuals").set_combat_pose(false)
	if not won:
		_hero.global_position = _entry_position
	_hero.set_physics_process(true)
	finished.emit(won)
	changed.emit()

