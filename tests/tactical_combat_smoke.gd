extends SceneTree

const Dice := preload("res://core/rules/dice_rules.gd")
const Grid := preload("res://scenes/world/tactical_grid.gd")
const Courtyard := preload("res://scenes/world/ashhaven_courtyard.tscn")

var _failed := false


func _initialize() -> void:
	call_deferred(&"_run")


func _run() -> void:
	_expect(not Dice.attack_hits(1, 100, 1), "Natural one always misses")
	_expect(Dice.attack_hits(20, 0, 100), "Natural twenty always hits")
	var rng := RandomNumberGenerator.new()
	rng.seed = 318
	var normal := Dice.roll_damage(rng, 1, 8, 3)
	rng.seed = 318
	var critical := Dice.roll_damage(rng, 1, 8, 3, true)
	_expect((critical - normal) in range(1, 9), "Critical adds exactly one extra damage die")

	var world := Courtyard.instantiate()
	root.add_child(world)
	var battle = world.get_node("Combat")
	var hero := world.get_node("Wanderer") as CharacterBody3D
	battle._rng.seed = 29
	var region := world.get_node("NavigationRegion") as NavigationRegion3D
	for frame in range(120):
		if NavigationServer3D.map_get_iteration_id(region.get_navigation_map()) > 0:
			break
		await physics_frame
	var start := InputEventKey.new()
	start.physical_keycode = KEY_ENTER
	start.pressed = true
	world.call(&"_unhandled_input", start)

	for frame in range(360):
		if battle.can_command():
			break
		await physics_frame

	if not battle.can_command():
		_expect(false, "Battle starts in the courtyard and reaches the player's turn")
		quit(1)
		return

	var visual := hero.get_node("Visuals")
	_expect(visual._weapon.visible and not visual._sheathed.visible, "The Wanderer draws the sword when battle begins")

	var old_cell: Vector2i = battle.hero_cell
	var cells: Array = battle.reachable_cells()
	_expect(not cells.is_empty() and battle.enemy_cell not in cells, "Movement excludes occupied enemy cell")
	_expect(Grid.world_to_cell(Grid.cell_center(old_cell)) == old_cell, "Grid coordinates round-trip at tile centers")

	if not cells.is_empty():
		var target: Vector2i = cells[0]
		await battle.move_to(target)
		_expect(battle.hero_cell == target and battle.movement_left == 5, "Movement follows the grid and consumes one step")
		_expect(hero.global_position.is_equal_approx(Grid.cell_center(target)), "Actor reaches the selected cell")
	battle.guard()
	_expect(not battle.action_available and not battle.attack(), "Guard spends the action and prevents an extra attack")
	battle.end_turn()
	_expect(not battle.player_turn, "End turn hands control to the Shade")

	for frame in range(360):
		if battle.can_command():
			break
		await physics_frame
	_expect(battle.can_command() and battle.action_available and battle.movement_left == 6, "Enemy completes its turn and player budget resets")
	_expect(battle.can_attack(), "Shade closes to melee distance")

	if not _failed:
		battle.enemy_hp = 1
		battle._rng.seed = 9
		# Retry misses without taking enemy turns so the transition itself stays deterministic.
		for attempt in range(20):
			if not battle.active:
				break
			battle.action_available = true
			battle.attack()
		_expect(not battle.active and hero.is_physics_processing(), "Victory restores exploration")
		await create_timer(0.55).timeout
		_expect(visual._sheathed.visible and not visual._weapon.visible, "The Wanderer sheathes the sword after the last strike")

	if not _failed:
		print("Tactical combat smoke passed")
	quit(1 if _failed else 0)


func _expect(condition: bool, message: String) -> void:
	if not condition:
		_failed = true
		push_error(message)
