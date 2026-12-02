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

	print("Overworld travel smoke passed: Ashhaven -> Basin trails -> Ashhaven")
	quit()


func _wait_until(condition: Callable) -> bool:
	for frame in range(720):
		if condition.call():
			return true
		await physics_frame
	return false


func _fail(message: String) -> void:
	push_error(message)
	quit(1)
