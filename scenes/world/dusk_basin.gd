extends "res://scenes/world/exploration_zone.gd"

const Shape := preload("res://art/geometry.gd")
const SITES := {
	&"RidgeHerbs": [Vector2(-22, -22), Vector2(-23.1, -22.9), &"herbs"],
	&"MeadowHerbs": [Vector2(9, 31), Vector2(8.5, 31.7), &"herbs"],
	&"EastHerbs": [Vector2(34, 14), Vector2(34.8, 14.1), &"herbs"],
	&"RidgeCache": [Vector2(-8, -37.5), Vector2(-8.8, -36.7), &"cache"],
	&"EastCache": [Vector2(46, -1), Vector2(46.4, -1.9), &"cache"],
	&"SouthCache": [Vector2(-22, 29), Vector2(-23.2, 29.5), &"cache"],
	&"FieldCamp": [Vector2(19.2, 19.6), Vector2(18.25, 20.25), &"camp"],
}
const REACH := 2.1

var _sites := Node3D.new()
var _pending_site: Area3D


func _ready() -> void:
	_sites.name = &"FieldSites"
	add_child(_sites)
	super._ready()
	# The coarse terrain bake can place path points above the collision surface.
	$Wanderer/NavigationAgent3D.path_desired_distance = 0.55
	for key: StringName in SITES:
		if not field_supplies.collected.has(key):
			_add_site(key)
	_add_sign(Vector2(-9.0, -6.5), &"HM_FIELD_NORTH_SIGN")
	_add_sign(Vector2(15.7, -0.2), &"HM_FIELD_EAST_SIGN")
	_add_sign(Vector2(-17.7, 5.3), &"HM_FIELD_SOUTH_SIGN")


func _has_field_inventory() -> bool:
	return true


func _interaction_mask() -> int:
	return 64


func _message_text(key: StringName) -> String:
	if key == &"HM_FIELD_INVENTORY":
		return tr(key) % [field_supplies.herbs, field_supplies.tonics]
	return super._message_text(key)


func _on_hud_command(command: StringName) -> void:
	super._on_hud_command(command)
	if not travel_locked and command == &"supplies":
		action_bar.show_notice(_message_text(&"HM_FIELD_INVENTORY"), 3.0)


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo and event.physical_keycode == KEY_I:
		_on_hud_command(&"supplies")
		get_viewport().set_input_as_handled()
		return
	super._unhandled_input(event)


func _cancel_walk() -> void:
	_pending_site = null
	super._cancel_walk()


func _on_manual_walk_started() -> void:
	_pending_site = null
	super._on_manual_walk_started()


func _handle_exploration_pick(hit: Dictionary) -> void:
	_pending_site = null
	var site := hit.get("collider") as Area3D
	if site == null or site.get_parent() != _sites:
		super._handle_exploration_pick(hit)
		return
	if _within_reach(site):
		wanderer.call(&"stop")
		destination.hide()
		_use_site(site)
	elif _walk_to(_ground(SITES[site.name][1])):
		_pending_site = site
		_set_message(&"HM_MOVING")
	else:
		_set_message(&"HM_BLOCKED")


func _on_arrived() -> void:
	super._on_arrived()
	var site := _pending_site
	_pending_site = null
	if is_instance_valid(site) and _within_reach(site):
		_use_site(site)


func _within_reach(site: Area3D) -> bool:
	var gap := site.global_position - wanderer.global_position
	return Vector2(gap.x, gap.z).length() <= REACH


func _use_site(site: Area3D) -> void:
	var message: StringName
	match SITES[site.name][2]:
		&"herbs":
			field_supplies.herbs += 1
			message = &"HM_FIELD_GATHERED"
		&"cache":
			field_supplies.tonics += 1
			message = &"HM_FIELD_SALVAGED"
		&"camp":
			if field_supplies.herbs < 2:
				action_bar.show_notice(tr(&"HM_FIELD_NEED_HERBS"))
				return
			field_supplies.herbs -= 2
			field_supplies.tonics += 1
			message = &"HM_FIELD_BREWED"
	if SITES[site.name][2] != &"camp":
		field_supplies.collected[site.name] = true
		_sites.remove_child(site)
		site.queue_free()
	action_bar.show_notice(tr(message) + "  " + _message_text(&"HM_FIELD_INVENTORY"), 3.5)


func _ground(point: Vector2) -> Vector3:
	return Vector3(point.x, region.call(&"height_at", point.x, point.y), point.y)


func _add_site(key: StringName) -> void:
	var site := Area3D.new()
	site.name = key
	site.position = _ground(SITES[key][0])
	site.collision_layer = 64
	site.collision_mask = 0
	site.monitoring = false
	var collider := CollisionShape3D.new()
	var shape := SphereShape3D.new()
	shape.radius = 0.75
	collider.shape = shape
	collider.position.y = 0.48
	site.add_child(collider)
	_sites.add_child(site)
	var wood := Shape.material(Color("#615043"))
	var iron := Shape.material(Color("#444950"), 0.5, 0.3)
	var label: String
	match SITES[key][2]:
		&"herbs":
			label = "HM_FIELD_HERBS"
			var leaf := Shape.material(Color("#8cad6c"))
			var flower := Shape.material(Color("#bf90c8"))
			for index in range(7):
				var polar := Vector2.from_angle(index * TAU / 7.0)
				var tip := Vector3(polar.x * 0.35, 0.34 + 0.08 * (index % 3), polar.y * 0.35)
				Shape.rod(site, Vector3.ZERO, tip, 0.025, leaf)
				Shape.sphere(site, tip, Vector3(0.16, 0.12, 0.16), flower)
		&"cache":
			label = "HM_FIELD_CACHE"
			Shape.box(site, Vector3(0, 0.27, 0), Vector3(0.87, 0.48, 0.55), wood)
			Shape.box(site, Vector3(0, 0.54, 0), Vector3(0.92, 0.13, 0.60), wood)
			for offset: float in [-0.29, 0.29]:
				Shape.box(site, Vector3(offset, 0.31, 0), Vector3(0.10, 0.58, 0.59), iron)
		&"camp":
			label = "HM_FIELD_CAMP"
			Shape.cylinder(site, Vector3(0, 0.35, 0), 0.49, 0.34, 0.46, iron)
			Shape.cylinder(site, Vector3(0, 0.59, 0), 0.44, 0.44, 0.045, Shape.material(Color("#778b5c")))
			var stone := Shape.material(Color("#77716b"))
			for index in range(8):
				var polar := Vector2.from_angle(index * TAU / 8.0)
				Shape.sphere(site, Vector3(polar.x * 0.62, 0.12, polar.y * 0.62), Vector3(0.34, 0.28, 0.32), stone)
	_add_label(site, label, 0.94)


func _add_sign(point: Vector2, key: StringName) -> void:
	var stand := Node3D.new()
	stand.position = _ground(point)
	add_child(stand)
	var wood := Shape.material(Color("#6d5140"))
	Shape.box(stand, Vector3(0, 0.57, 0), Vector3(0.11, 1.14, 0.11), wood)
	Shape.box(stand, Vector3(0, 1.02, 0), Vector3(0.87, 0.19, 0.15), wood)
	_add_label(stand, key, 1.36)


func _add_label(parent: Node3D, key: String, height: float) -> void:
	var label := Label3D.new()
	label.position.y = height
	label.text = key
	label.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	label.pixel_size = 0.009
	label.font_size = 25
	label.outline_size = 7
	label.visibility_range_end = 29.0
	label.modulate = Color("#d9c99d")
	parent.add_child(label)
