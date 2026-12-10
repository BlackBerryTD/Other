extends SceneTree

const Overworld := preload("res://scenes/world/overworld.tscn")


func _initialize() -> void:
	call_deferred(&"_run")


func _run() -> void:
	Engine.time_scale = 3.0
	var world := Overworld.instantiate()
	root.add_child(world)
	if not await _wait_until(func() -> bool: return world.zone._navigation_ready()):
		_fail("Ashhaven navigation failed to synchronize")
		return
	if not world.zone._walk_to(Vector3(14.5, 0, 6.35)):
		_fail("Ashhaven causeway is unreachable")
		return
	if not await _wait_until(func() -> bool: return world._intro.visible):
		_fail("First departure did not show the intro")
		return
	if world.current_zone != &"ashhaven" or world.zone._walk_to(Vector3(9, 0, 6.35)):
		_fail("The intro did not hold travel input inside Ashhaven")
		return
	world._intro.get_node("Center/Content/Actions/Continue").pressed.emit()
	if not await _wait_until(func() -> bool: return world.current_zone == &"basin" and not world.transitioning):
		_fail("Walking across the causeway did not load Dusk Basin")
		return
	if world.zone.wanderer.global_position.distance_to(Vector3(-20, 0, 0)) > 0.4:
		_fail("The Basin entry marker did not place the player on the road")
		return

	for point: Vector3 in [Vector3(-3.5, 0, -8.0), Vector3(15, 0, -6.0), Vector3(3, 0, 2.0)]:
		if not world.zone._walk_to(point):
			_fail("A route between Basin landmarks is missing")
			return
		if not await _wait_until(func() -> bool: return world.zone.wanderer.global_position.distance_to(point) < 0.35):
			_fail("The traveler did not reach a Basin landmark")
			return
	if world.discovered_landmarks.size() != 2 or not world.departure_intro_seen:
		_fail("Travel did not retain the intro state and both landmark discoveries")
		return

	for point: Vector3 in [Vector3(-12.2, 0, 7.13), Vector3(-7.9, 0, 7.55), Vector3(7.5, 0, -12.4), Vector3(10.3, 0, -14.9), Vector3(15, 0, -12)]:
		if not await _walk_near(world, point):
			_fail("The new woodland trails did not reach %s" % point)
			return

	var slope := Vector3(10.0, world.zone.region.height_at(10.0, 7.1), 7.1)
	if not world.zone._walk_to(slope):
		_fail("The shore viewing point is unreachable")
		return
	var marker: MeshInstance3D = world.zone.destination
	var query := PhysicsRayQueryParameters3D.create(marker.global_position + Vector3.UP, marker.global_position - Vector3.UP, 1)
	var hit := world.zone.get_world_3d().direct_space_state.intersect_ray(query) as Dictionary
	if hit.is_empty() or marker.global_basis.y.dot(hit.normal) < 0.995 or marker.global_position.distance_to(hit.position) > 0.10:
		_fail("The movement marker does not follow the ground on the slope")
		return

	if not world.zone._walk_to(Vector3(-24.4, 0, 0)):
		_fail("The return passage is unreachable")
		return
	if not await _wait_until(func() -> bool: return world.current_zone == &"ashhaven" and not world.transitioning):
		_fail("The road did not return the traveler to Ashhaven")
		return
	if world.zone.wanderer.global_position.distance_to(Vector3(9.55, 0, 6.35)) > 0.4:
		_fail("The return marker did not place the traveler inside the gate")
		return
	if world.get_node("Areas").get_child_count() != 1 or not world.zone._navigation_ready():
		_fail("Travel left duplicate zones or an inactive navigation map")
		return
	if not world.zone._walk_to(Vector3(14.5, 0, 6.35)):
		_fail("Could not leave Ashhaven a second time")
		return
	if not await _wait_until(func() -> bool: return world._intro.visible or (world.current_zone == &"basin" and not world.transitioning)):
		_fail("Second departure did not complete")
		return
	if world._intro.visible or world.zone.discovered_landmarks.size() != 2:
		_fail("Re-entering the Basin replayed the intro or lost discoveries")
		return

	if not await _walk_near(world, Vector3(20.5, 0, -3.2)):
		_fail("The Observatory approach is unreachable from the Basin")
		return
	if not world.discovered_landmarks.has(&"HM_OBSERVATORY"):
		_fail("Approaching the Observatory did not discover it")
		return
	_click_at(world, Vector3(23, 1, -3.2))
	if not await _wait_until(func() -> bool: return world.current_zone == &"observatory" and not world.transitioning):
		_fail("Clicking the Observatory passage did not lead into the entry hall")
		return
	if world.zone.wanderer.global_position.distance_to(Vector3(-6, 0, 0)) > 0.4:
		_fail("The Observatory entrance placed the traveler away from the door")
		return
	if not await _walk_near(world, Vector3(0.9, 0, 0)):
		_fail("The armillary cannot be reached")
		return
	if not world.discovered_landmarks.has(&"HM_OBSERVATORY_ARMILLARY") or not world.zone.get_node("HUD/Discovery").visible:
		_fail("The armillary inscription did not appear")
		return
	var discovery: Label = world.zone.get_node("HUD/Discovery")
	TranslationServer.set_locale("en")
	if not await _wait_until(func() -> bool: return discovery.text.contains(tr("HM_OBSERVATORY_ARMILLARY"))):
		_fail("The discovery did not switch to English")
		return
	TranslationServer.set_locale("ru")
	if not await _wait_until(func() -> bool: return discovery.text.contains(tr("HM_OBSERVATORY_ARMILLARY"))):
		_fail("The discovery did not switch to Russian")
		return

	if not world.zone._walk_to(Vector3(-8.75, 0, 0)):
		_fail("The Observatory exit is unreachable")
		return
	if not await _wait_until(func() -> bool: return world.current_zone == &"basin" and not world.transitioning):
		_fail("The Observatory exit did not lead back to the Basin")
		return
	if world.zone.wanderer.global_position.distance_to(Vector3(20, 0, -3.2)) > 0.4 or world.discovered_landmarks.size() != 4:
		_fail("Returning to the Basin lost discoveries or placed the traveler incorrectly")
		return
	_click_at(world, Vector3(23, 1, -3.2))
	if not await _wait_until(func() -> bool: return world.current_zone == &"observatory" and not world.transitioning):
		_fail("The Observatory cannot be revisited")
		return
	if world.zone.get_node("HUD/Discovery").visible or not world.zone.get_node("Landmarks/Armillary").visible:
		_fail("Revisiting the Observatory replayed or lost the armillary discovery")
		return
	print("Overworld travel smoke passed: intro, all discoveries, Observatory round trip and localization")
	quit()


func _walk_near(world: Node, point: Vector3) -> bool:
	if not world.zone._walk_to(point):
		return false
	return await _wait_until(func() -> bool: return world.zone.wanderer.global_position.distance_to(point) < 0.35)


func _click_at(world: Node, point: Vector3) -> void:
	var event := InputEventMouseButton.new()
	event.button_index = MOUSE_BUTTON_LEFT
	event.pressed = true
	event.position = world.zone.camera.unproject_position(point)
	root.push_input(event, true)


func _wait_until(condition: Callable) -> bool:
	for frame in range(720):
		if condition.call():
			return true
		await physics_frame
	return false


func _fail(message: String) -> void:
	push_error(message)
	quit(1)
