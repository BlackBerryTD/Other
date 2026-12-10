extends SceneTree

const Overworld := preload("res://scenes/world/overworld.tscn")

var _world: Node


func _initialize() -> void:
	call_deferred(&"_run")


func _run() -> void:
	Engine.time_scale = 4.0
	_world = Overworld.instantiate()
	root.add_child(_world)
	await _world._transition_to(&"observatory", &"FromBasin")

	if not await _walk_through(Vector3(8.68, 0, 0), &"observatory_fork"):
		_fail("The vestibule does not lead to the junction")
		return
	if not await _walk_through(Vector3(10.16, 0, 0), &"observatory_guard"):
		_fail("The junction has no direct route to the Guardian Hall")
		return
	if _world.zone.combat.active or _world.zone.get_node("ToArchive").unlocked or _world.zone.get_node("ToSanctum").unlocked:
		_fail("The west entrance did not preserve the sealed side passage and Reliquary")
		return
	if not await _walk_through(Vector3(-10.16, 0, 0), &"observatory_fork"):
		_fail("The Guardian Hall has no return route to the junction")
		return
	if not await _walk_through(Vector3(-1, 0, -7.42), &"observatory_archive"):
		_fail("The junction does not lead to the Archive")
		return

	if not _world.zone._walk_to(Vector3(-3.25, 0, -7.42)):
		_fail("The sealed passage cannot be approached")
		return
	if not await _wait_until(func() -> bool: return _world.zone._message == &"HM_ARCHIVE_LOCKED"):
		_fail("The closed Archive passage did not stop the traveler")
		return
	if _world.current_zone != &"observatory_archive" or _world.observatory_progress.archive_open:
		_fail("The Archive gate opened before the seals were aligned")
		return

	await _click_seal(&"Sun")
	if not await _wait_until(func() -> bool: return _world.zone._message == &"HM_ARCHIVE_RESET"):
		_fail("An incorrect first seal did not reset the puzzle")
		return
	var sequence := [&"Moon", &"Star", &"Sun"]
	for index in range(sequence.size()):
		await _click_seal(sequence[index])
		if not await _wait_until(func() -> bool: return _world.observatory_progress.archive_seals == index + 1):
			_fail("The correct Archive seal could not be activated: %s" % sequence[index])
			return
	if not _world.observatory_progress.archive_open or not _world.zone._exit.unlocked:
		_fail("The three seals did not unlock the side passage")
		return

	if not await _walk_through(Vector3(-3.25, 0, -7.42), &"observatory_guard"):
		_fail("The Archive shortcut did not lead into the Guardian Hall")
		return
	if _world.zone.wanderer.global_position.distance_to(Vector3(-3.25, 0, -5.75)) > 0.4:
		_fail("The shortcut did not place the traveler at the side entrance")
		return
	var battle: Node = _world.zone.combat
	battle._rng.seed = 9
	if _world.zone.get_node("ToSanctum").unlocked or not _world.zone._walk_to(Vector3(-3.25, 0, -3.1)):
		_fail("The Reliquary was open before defeating the Guardian")
		return
	if not await _wait_until(func() -> bool: return battle.can_command()):
		_fail("Entering the hall did not start a tactical encounter")
		return
	if _world.zone._can_travel():
		_fail("A battle allowed room travel")
		return
	for turn in range(5):
		if not battle.active:
			break
		var path: Array = battle._board.approach(battle.hero_cell, battle.enemy_cell)
		if not path.is_empty():
			var target: Vector2i = path[mini(path.size(), battle.movement_left) - 1]
			if target not in battle.reachable_cells():
				_fail("The Guardian could not be approached on the tactical grid")
				return
			await battle.move_to(target)
		if battle.can_attack():
			battle._rng.seed = _critical_seed()
			battle.attack()
		if battle.active:
			battle.end_turn()
			if not await _wait_until(func() -> bool: return battle.can_command() or not battle.active):
				_fail("The Guardian turn did not complete")
				return
	if battle.active or not _world.observatory_progress.guardian_defeated or not _world.zone.get_node("ToSanctum").unlocked:
		_fail("Victory did not persist or unlock the Reliquary")
		return

	if not await _walk_through(Vector3(10.16, 0, 0), &"observatory_sanctum"):
		_fail("The defeated Guardian still blocks the Reliquary")
		return
	if not _world.zone._walk_to(Vector3(1.08, 0, 0)):
		_fail("The lens cannot be approached")
		return
	if not await _wait_until(func() -> bool: return _world.discovered_landmarks.has(&"HM_OBSERVATORY_LENS")):
		_fail("The Reliquary discovery did not appear")
		return
	if not await _walk_through(Vector3(-10.16, 0, 0), &"observatory_guard"):
		_fail("The Reliquary has no return route")
		return
	if _world.zone.combat.active or not _world.zone.get_node("ToSanctum").unlocked:
		_fail("Re-entering the Guardian Hall reset the encounter")
		return
	if not await _walk_through(Vector3(-3.25, 0, -7.42), &"observatory_archive"):
		_fail("The side passage did not remain open on the return route")
		return
	if not _world.zone._exit.unlocked or not _world.discovered_landmarks.has(&"HM_OBSERVATORY_LENS"):
		_fail("Archive or discovery progression was lost after traveling")
		return
	if not await _walk_through(Vector3(-10.16, 0, 0), &"observatory_fork"):
		_fail("The Archive has no return route to the junction")
		return
	if not await _walk_through(Vector3(-10.16, 0, 0), &"observatory"):
		_fail("The junction has no return route to the original vestibule")
		return
	if not await _walk_through(Vector3(-8.75, 0, 0), &"basin"):
		_fail("The Observatory cannot be exited after completing the new rooms")
		return
	print("Observatory smoke passed: both branches, locked gate, seals, Guardian victory, Reliquary and retained progress")
	quit()


func _click_seal(id: StringName) -> void:
	var seal := _world.zone.get_node(NodePath("Seals/" + String(id))) as Area3D
	await process_frame
	var click := InputEventMouseButton.new()
	click.button_index = MOUSE_BUTTON_LEFT
	click.pressed = true
	click.position = _world.zone.camera.unproject_position(seal.global_position + Vector3.UP * 1.32)
	root.push_input(click, true)


func _walk_through(point: Vector3, destination: StringName) -> bool:
	if not _world.zone._walk_to(point):
		return false
	return await _wait_until(func() -> bool: return _world.current_zone == destination and not _world.transitioning)


func _critical_seed() -> int:
	var rng := RandomNumberGenerator.new()
	for seed_value in range(200):
		rng.seed = seed_value
		if rng.randi_range(1, 20) == 20:
			return seed_value
	return 0


func _wait_until(condition: Callable) -> bool:
	for frame in range(650):
		if condition.call():
			return true
		await physics_frame
	return false


func _fail(message: String) -> void:
	push_error(message)
	quit(1)
