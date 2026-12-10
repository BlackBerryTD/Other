extends SceneTree

const World := preload("res://scenes/world/overworld.gd")
const Creator := preload("res://scenes/characters/creator/character_creator.gd")
const Profile := preload("res://core/character_profile.gd")
const Save := preload("res://core/journey_save.gd")
const Projectile := preload("res://art/combat_projectile.gd")


func _initialize() -> void:
	call_deferred("_run")


func _run() -> void:
	if FileAccess.file_exists(Save.PATH):
		_fail("Run this scenario with a clean XDG_DATA_HOME so it cannot overwrite an existing journey")
		return
	Engine.time_scale = 3.0
	TranslationServer.set_locale("ru")
	var world: World = load("res://scenes/world/overworld.tscn").instantiate()
	world.character_profile = Profile.new(&"Elf", &"Ranger")
	change_scene_to_node(world)
	await scene_changed
	if not await _wait_until(world.zone._navigation_ready):
		_fail("Ashhaven navigation did not synchronize")
		return
	if world.zone.action_bar._controls.visible:
		_fail("The battle controls appeared during exploration")
		return
	_key(KEY_J)
	if world._panel.mode != &"journal" or not world.zone.travel_locked:
		_fail("J did not open the journal and block world input")
		return
	_key(KEY_I)
	if world._panel.mode != &"inventory" or not world.zone.travel_locked:
		_fail("I did not switch from the journal to the inventory")
		return
	var menu_position := world.zone.wanderer.global_position
	Input.action_press(&"walk_forward")
	for frame in range(12):
		await physics_frame
	Input.action_release(&"walk_forward")
	if world.zone.wanderer.global_position.distance_to(menu_position) > 0.1:
		_fail("The traveler moved while the inventory was open")
		return
	_key(KEY_ESCAPE)
	if not world._panel.mode.is_empty() or world.zone.travel_locked:
		_fail("Escape did not close the inventory and restore control")
		return
	_key(KEY_F1)
	if not world.zone.action_bar.has_notice() or world.zone.action_bar._controls.visible:
		_fail("F1 did not show a temporary hint without showing controls")
		return
	var before := world.zone.wanderer.global_position
	Input.action_press(&"walk_forward")
	for frame in range(12):
		await physics_frame
	Input.action_release(&"walk_forward")
	if world.zone.wanderer.global_position.distance_to(before) < 0.6:
		_fail("WASD movement did not move the traveler")
		return
	world.zone._on_hud_command(&"duel")
	if not await _wait_until(func() -> bool: return world.zone.combat.can_command()):
		_fail("Could not begin the ranger's duel")
		return
	if not world.zone.action_bar._controls.visible:
		_fail("The battle controls stayed hidden after combat started")
		return
	_key(KEY_J)
	if not world._panel.mode.is_empty():
		_fail("The journal opened while the duel was active")
		return
	var combat = world.zone.combat
	combat.enemy_armor = 1
	for cell: Vector2i in combat._paths.keys():
		var offset: Vector2i = (cell - combat.enemy_cell).abs()
		if offset.x + offset.y in [2, 3] and combat._board.has_line_of_fire(cell, combat.enemy_cell):
			combat.move_to(cell)
			break
	if not await _wait_until(func() -> bool: return combat.can_attack()):
		_fail("The ranger could not reach a shooting position")
		return
	var hp: int = combat.enemy_hp
	if not combat.attack() or combat.can_command() or combat.enemy_hp != hp:
		_fail("The shot did not hold combat input and defer damage until impact")
		return
	if not await _wait_until(func() -> bool: return combat.get_children().any(func(node: Node) -> bool: return node is Projectile)):
		_fail("The ranged attack did not spawn a 3D projectile")
		return
	_key(KEY_F5)
	if FileAccess.file_exists(Save.PATH):
		_fail("The game accepted a save during a duel")
		return
	if not await _wait_until(func() -> bool: return combat.can_command()):
		_fail("The projectile did not release combat input")
		return
	combat._finish(true)
	world.departure_intro_seen = true
	await world._transition_to(&"basin", &"FromAshhaven")
	if world.current_zone != &"basin":
		_fail("The Basin did not load")
		return
	for site: StringName in [&"RidgeHerbs", &"MeadowHerbs", &"EastCache", &"FieldCamp"]:
		var area := world.zone.get_node("FieldSites/" + String(site)) as Area3D
		await physics_frame
		world.zone._handle_exploration_pick({"collider": area})
		if site == &"FieldCamp":
			if not await _wait_until(func() -> bool: return world.field_supplies.tonics == 2, 1200):
				_fail("The field camp did not brew a tonic")
				return
		elif not await _wait_until(func() -> bool: return world.field_supplies.collected.has(site), 1200):
			_fail("The route or interaction failed for %s" % site)
			return
	world.observatory_progress.archive_seals = 2
	var saved_position := world.zone.wanderer.global_position
	_key(KEY_F5)
	var saved := Save.read(World.ROUTES.keys())
	if saved.is_empty():
		_fail("F5 did not produce a readable journey")
		return
	var menu_scene: String = ProjectSettings.get_setting("application/run/main_scene")
	change_scene_to_file(menu_scene)
	await scene_changed
	var menu := current_scene as Creator
	if not menu.get_node("%ContinueJourney").visible:
		_fail("The creator did not offer to continue the saved journey")
		return
	menu.get_node("%ContinueJourney").pressed.emit()
	await scene_changed
	world = current_scene as World
	if not await _wait_until(func() -> bool: return not world.transitioning):
		_fail("The saved journey could not be loaded")
		return
	if world.current_zone != &"basin" or world.character_profile.role != &"Ranger":
		_fail("The saved journey lost its zone or class")
		return
	if world.zone.wanderer.global_position.distance_to(saved_position) > 0.3:
		_fail("The traveler did not return to the saved position")
		return
	if world.field_supplies.tonics != 2 or world.field_supplies.herbs != 0 or world.observatory_progress.archive_seals != 2:
		_fail("Supplies or partial archive progress were lost")
		return
	if world.zone.has_node("FieldSites/RidgeHerbs") or not world.zone.has_node("FieldSites/FieldCamp"):
		_fail("Save restoration spawned collected resources or removed the camp")
		return
	if not world.field_supplies.tonic_brewed or not world.field_supplies.shade_won:
		_fail("Completed quests were lost after loading")
		return
	_key(KEY_J)
	if world._panel.mode != &"journal":
		_fail("The journal could not be opened after loading")
		return
	var completed := world._panel._entries.find_children("*", "Label", true, false)
	if not completed.any(func(label: Label) -> bool: return label.text == "✓  " + tr(&"HM_QUEST_TONIC")):
		_fail("The journal did not display the completed brewing quest")
		return
	_key(KEY_I)
	var inventory := world._panel._entries.find_children("*", "Label", true, false)
	if not inventory.any(func(label: Label) -> bool: return label.text == tr(&"HM_INV_WEAPON_RANGER")) or not inventory.any(func(label: Label) -> bool: return label.text == "×2"):
		_fail("The inventory did not show the ranger's equipment and saved tonics")
		return
	print("Reconstructed release passed: WASD, projectile, field routes, brewing, F5, Continue, journal and inventory")
	quit()


func _key(code: Key) -> void:
	var event := InputEventKey.new()
	event.physical_keycode = code
	event.pressed = true
	root.push_input(event)


func _wait_until(condition: Callable, frames := 360) -> bool:
	for frame in range(frames):
		if condition.call():
			return true
		await physics_frame
	return false


func _fail(message: String) -> void:
	push_error(message)
	quit(1)
