extends Node3D

signal travel_requested(destination: StringName, arrival: StringName)
signal checkpoint_requested
signal help_requested

const ActionBar := preload("res://scenes/ui/action_bar.gd")
const FieldSupplies := preload("res://scenes/world/field_supplies.gd")
const ObservatoryProgress := preload("res://scenes/world/observatory/observatory_progress.gd")
const CharacterProfile := preload("res://core/character_profile.gd")
const Passage := preload("res://scenes/world/world_passage.gd")
const MAX_SNAP_DISTANCE := 0.85

@onready var camera: Camera3D = $IsometricCamera
@onready var region: NavigationRegion3D = $NavigationRegion
@onready var wanderer: CharacterBody3D = $Wanderer
@onready var destination: MeshInstance3D = $Destination

@onready var action_bar: ActionBar = $HUD/ActionBar

var travel_locked := false
var field_supplies := FieldSupplies.new()
var observatory_progress: ObservatoryProgress = ObservatoryProgress.new()
var discovered_landmarks: Dictionary[StringName, bool] = {}
var character_profile: CharacterProfile


func _ready() -> void:
	action_bar.command_requested.connect(_on_hud_command)
	wanderer.connect(&"manual_walk_started", _on_manual_walk_started)
	for passage in find_children("*", "Area3D", true, false):
		if passage is Passage:
			passage.crossed.connect(_on_passage_crossed)
	region.bake_navigation_mesh(false)


func set_entry(marker: StringName) -> void:
	if not marker.is_empty():
		var entry := get_node(NodePath("Entries/" + String(marker))) as Marker3D
		$Wanderer.position = entry.position


func configure_character(profile: CharacterProfile) -> void:
	character_profile = profile
	if profile != null:
		$Wanderer/Visuals.character_race = profile.race
		$Wanderer/Visuals.character_role = profile.role


func lock_travel(locked: bool) -> void:
	travel_locked = locked
	action_bar.visible = not locked
	wanderer.set(&"manual_walk_enabled", not locked)
	set_process_unhandled_input(not locked)
	if locked:
		wanderer.call(&"stop")
		destination.hide()


func _input(event: InputEvent) -> void:
	if travel_locked or not event is InputEventKey or not event.pressed or event.echo:
		return
	match event.physical_keycode:
		KEY_F1:
			if _can_travel():
				help_requested.emit()
			else:
				action_bar.toggle_help()
		KEY_F5: checkpoint_requested.emit()
		_: return
	get_viewport().set_input_as_handled()


func _on_hud_command(command: StringName) -> void:
	if travel_locked:
		return
	match command:
		&"language": _switch_language()
		&"save": checkpoint_requested.emit()


func _switch_language() -> void:
	TranslationServer.set_locale("en" if TranslationServer.get_locale().begins_with("ru") else "ru")


func _on_manual_walk_started() -> void:
	destination.hide()


func checkpoint_position_is_safe(point: Vector3) -> bool:
	if not _navigation_ready():
		return false
	var nearest := NavigationServer3D.map_get_closest_point(region.get_navigation_map(), point)
	return nearest.distance_to(point) <= MAX_SNAP_DISTANCE


func restore_position(point: Vector3) -> bool:
	if not checkpoint_position_is_safe(point):
		return false
	var nearest := NavigationServer3D.map_get_closest_point(region.get_navigation_map(), point)
	wanderer.global_position = nearest + Vector3.UP * 0.035
	wanderer.velocity = Vector3.ZERO
	wanderer.reset_physics_interpolation()
	camera.call(&"reset_focus")
	return true


func _can_travel() -> bool:
	return not travel_locked


func _on_passage_crossed(next_zone: StringName, arrival: StringName) -> void:
	if _can_travel():
		travel_requested.emit(next_zone, arrival)


func _pick(screen_position: Vector2, pick_enemy: bool = false, extra_mask: int = 0) -> Dictionary:
	var origin := camera.project_ray_origin(screen_position)
	var end := origin + camera.project_ray_normal(screen_position) * 150.0
	var mask := 3 | (16 if pick_enemy else 8) | extra_mask
	var query := PhysicsRayQueryParameters3D.create(origin, end, mask)
	query.collide_with_areas = true
	return get_world_3d().direct_space_state.intersect_ray(query)


func _walk_to(point: Vector3) -> bool:
	if not _navigation_ready() or travel_locked:
		return false
	var map := region.get_navigation_map()
	var goal := NavigationServer3D.map_get_closest_point(map, point)
	var route := NavigationServer3D.map_get_path(map, wanderer.global_position, goal, true)
	if goal.distance_to(point) > MAX_SNAP_DISTANCE or route.is_empty() or route[-1].distance_to(goal) > MAX_SNAP_DISTANCE:
		return false
	wanderer.call(&"move_to", goal)
	_place_destination(goal, point.y)
	destination.show()
	return true


func _place_destination(goal: Vector3, fallback_y: float) -> void:
	var query := PhysicsRayQueryParameters3D.create(goal + Vector3.UP, goal - Vector3.UP * 1.3, 1)
	var hit := get_world_3d().direct_space_state.intersect_ray(query)
	var ground := hit.get("collider") as Node3D
	if ground == null or not ground.is_in_group(&"prototype_ground"):
		destination.global_transform = Transform3D(Basis.IDENTITY, Vector3(goal.x, fallback_y + 0.045, goal.z))
		return
	var normal: Vector3 = hit.normal
	var surface: Vector3 = hit.position
	destination.global_transform = Transform3D(Basis(Quaternion(Vector3.UP, normal)), surface + normal * 0.055)


func _navigation_ready() -> bool:
	var map := region.get_navigation_map()
	if NavigationServer3D.map_get_iteration_id(map) == 0:
		return false
	# A default map can exist before its baked region has synchronized.
	return NavigationServer3D.map_get_closest_point_owner(map, wanderer.global_position) == region.get_rid()
