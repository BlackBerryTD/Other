extends SceneTree

const Profile := preload("res://core/character_profile.gd")
const TitleMenu := preload("res://scenes/ui/title_menu.gd")
const Creator := preload("res://scenes/characters/creator/character_creator.gd")


func _initialize() -> void:
	call_deferred("_run")


func _run() -> void:
	Engine.time_scale = 3.0
	TranslationServer.set_locale("en")
	if change_scene_to_file(ProjectSettings.get_setting("application/run/main_scene")) != OK:
		_fail("The game entry point could not be opened")
		return
	await scene_changed
	var title := current_scene as TitleMenu
	if title == null or title.get_node("Painting").texture == null:
		_fail("The game did not open the illustrated title screen")
		return
	title.get_node("%Settings").pressed.emit()
	if not title.get_node("%Options").visible or title.get_node("%Landing").visible:
		_fail("The title screen did not show its settings")
		return
	title.get_node("%Back").pressed.emit()
	title.get_node("%Play").pressed.emit()
	await scene_changed
	TranslationServer.set_locale("en")
	var menu := current_scene as Creator
	if menu == null:
		_fail("The game did not open the character creator")
		return
	for race in Profile.RACES:
		_choose(menu.get_node("%Races/" + String(race)))
		for role in Profile.CLASSES:
			_choose(menu.get_node("%Classes/" + String(role)))
			if menu._model.character_race != race or menu._model.character_role != role:
				_fail("The preview did not use %s / %s" % [race, role])
				return
			if menu._model.find_children("*", "MeshInstance3D", true, false).size() < 10:
				_fail("Missing mesh parts for %s / %s" % [race, role])
				return
		await process_frame

	menu.get_node("%Language").pressed.emit()
	if not TranslationServer.get_locale().begins_with("ru") or menu.get_node("%ModelCaption").text != "Дитя Завесы · Следопыт":
		_fail("The selected character was not localized")
		return
	_choose(menu.get_node("%Races/Dwarf"))
	_choose(menu.get_node("%Classes/Wizard"))
	menu.get_node("%Start").pressed.emit()
	await scene_changed
	var world := current_scene
	if world.character_profile.race != &"Dwarf" or world.character_profile.role != &"Wizard":
		_fail("Starting the game lost the selected race or class")
		return
	if not await _wait_until(func() -> bool: return world.zone._navigation_ready()):
		_fail("Could not begin the journey in Ashhaven")
		return
	world.zone._requested_combat = true
	if not await _wait_until(func() -> bool: return world.zone.combat.active):
		_fail("The selected character could not start a fight")
		return
	var combat = world.zone.combat
	if combat.hero_max_hp != 16 or combat._hero_armor != 11 or combat._hero_die != 8:
		_fail("The encounter ignored the wizard's statistics")
		return
	combat._finish(true)
	world.departure_intro_seen = true
	await world._transition_to(&"basin", &"FromAshhaven")
	var model := world.zone.wanderer.get_node("Visuals") as Node3D
	if world.current_zone != &"basin" or model.character_race != &"Dwarf" or model.character_role != &"Wizard":
		_fail("Travel replaced the selected character")
		return
	print("Character creator passed: 25 previews, language switch, launch, class stats and travel")
	quit()


func _choose(button: Button) -> void:
	button.button_pressed = true
	button.pressed.emit()


func _wait_until(condition: Callable) -> bool:
	for frame in range(240):
		if condition.call():
			return true
		await physics_frame
	return false


func _fail(message: String) -> void:
	push_error(message)
	quit(1)
