extends Node3D

const Shape := preload("res://art/geometry.gd")
const PixelCast := preload("res://art/characters/pixel_cast_mesh.gd")

@export var is_shade := false
@export var guardian := false

var character_race: StringName
var character_role: StringName

var _hips: Array[Node3D] = []
var _knees: Array[Node3D] = []
var _shoulders: Array[Node3D] = []
var _elbows: Array[Node3D] = []
var _last_position: Vector3
var _phase := 0.0
var _stride := 0.0
var _time := 0.0
var _pose: StringName
var _pose_age := 0.0
var _combat := false
var _costume: Node3D
var _torso: Node3D
var _head: Node3D
var _cloak: Node3D
var _sheathed: Node3D
var _weapon: Node3D
var _release_anchor: Node3D


func _ready() -> void:
	_last_position = global_position
	var model_key: StringName = &"Bronze_Guardian" if guardian else (&"Breakwater_Shade" if is_shade else &"Wanderer")
	var height := 44 if is_shade or guardian else 42
	var width := 7 if guardian else 6
	var leg_width := 4 if guardian else 3
	if not character_race.is_empty():
		var rig := PixelCast.character_rig(character_race, character_role)
		height = rig.x
		width = rig.y
		leg_width = rig.z
	var parts := PixelCast.model(model_key) if character_race.is_empty() else PixelCast.model(character_role, character_race)
	var waist := roundi(height * 0.51)
	var knee := roundi(waist * 0.51)
	var shoulder := height - 11
	var meter := PixelCast.UNIT

	_costume = _joint(self, Vector3.ZERO)
	_torso = _joint(_costume, Vector3(0, waist * meter, 0))
	_mount(parts[&"torso"], _torso)
	_head = _joint(_torso, Vector3(0, (height - 8 - waist) * meter, 0))
	_mount(parts[&"head"], _head)

	for index in range(2):
		var side := -1.0 if index == 0 else 1.0
		var label := "left" if index == 0 else "right"
		var hip := _joint(_costume, Vector3(side * leg_width * meter, waist * meter, 0))
		var lower := _joint(hip, Vector3(0, (knee - waist) * meter, 0))
		_hips.append(hip)
		_knees.append(lower)
		_mount(parts[StringName(label + "_leg")], hip)
		_mount(parts[StringName(label + "_boot")], lower)
		var arm := _joint(_torso, Vector3(side * width * meter, (shoulder - waist) * meter, 0))
		var forearm := _joint(arm, Vector3(side * meter, -5 * meter, -meter))
		_shoulders.append(arm)
		_elbows.append(forearm)
		_mount(parts[StringName(label + "_arm")], arm)
		_mount(parts[StringName(label + "_forearm")], forearm)
	if parts.has(&"cape"):
		_cloak = _joint(_torso, Vector3(0, (shoulder - waist) * meter, 0.03))
		_mount(parts[&"cape"], _cloak)
	if parts.has(&"sheath"):
		_sheathed = _mount(parts[&"sheath"], _costume)
	if parts.has(&"weapon"):
		_weapon = _mount(parts[&"weapon"], _elbows[0 if character_role == &"Ranger" else 1])
		if character_role == &"Wizard":
			_release_anchor = _joint(_weapon, Vector3(width + 2.4, height - 3.0, -4.5) * meter)
		elif character_role == &"Ranger":
			_release_anchor = _joint(_weapon, Vector3(-width - 4.5, (waist + height - 13) * 0.5, -4.5) * meter)
	_update_weapon_visibility()


func _joint(parent: Node3D, at: Vector3) -> Node3D:
	var pivot := Node3D.new()
	pivot.position = at
	parent.add_child(pivot)
	return pivot


func _mount(mesh: Mesh, pivot: Node3D) -> MeshInstance3D:
	var from_model := to_local(pivot.global_position)
	return Shape.mesh(pivot, mesh, null, -from_model)


func set_combat_pose(enabled: bool) -> void:
	_combat = enabled
	_update_weapon_visibility()


func _update_weapon_visibility() -> void:
	if _sheathed == null:
		return
	var drawn := _combat or (_pose == &"attack" and _pose_age < 0.49)
	_sheathed.visible = not drawn
	_weapon.visible = drawn


func play_pose(pose: StringName) -> void:
	_pose = pose
	_pose_age = 0.0


func ranged_origin() -> Vector3:
	return _release_anchor.global_position if _release_anchor != null else global_position + Vector3.UP * 1.06


func _process(delta: float) -> void:
	var pace := global_position.distance_to(_last_position) / maxf(delta, 0.0001)
	_last_position = global_position
	if not is_visible_in_tree():
		return
	_time += delta
	_pose_age += delta
	_update_weapon_visibility()
	_stride = move_toward(_stride, 1.0 if pace > 0.40 and pace < 16.0 else 0.0, delta * 8.0)
	_phase += delta * clampf(pace * 2.45, 5.2, 15.0) if _stride > 0.025 else 0.0
	var swing := sin(_phase) * _stride
	var relaxed := 1.0 - _stride
	var breathing := sin(_time * 2.65) * relaxed
	var strike := _pulse(&"attack", 0.49)
	var bow := _pulse(&"bow_release", 0.46)
	var casting := _pulse(&"staff_cast", 0.54)
	var hit := _pulse(&"hit", 0.34)
	var guard := _pulse(&"guard", 0.67)
	var ready := 1.0 if _combat else 0.0
	for side in range(2):
		var sign_value := -1.0 if side == 0 else 1.0
		var step := swing * sign_value
		_hips[side].rotation.x = step * (0.36 if guardian else 0.42) - ready * 0.083
		_knees[side].rotation.x = maxf(step, 0.0) * 0.59 + ready * 0.09
		_shoulders[side].rotation.x = -step * 0.36 - ready * 0.19
		_shoulders[side].rotation.z = sign_value * (0.06 + ready * 0.085)
		_elbows[side].rotation.x = -0.19 - absf(step) * 0.26 - ready * (0.33 if side == 1 else 0.14)
		if is_shade and not guardian:
			_shoulders[side].rotation.x -= 0.11 if side == 0 else 0.24
			_elbows[side].rotation.z = 0.09 if side == 0 else -0.14
		elif not is_shade and side == 0:
			_elbows[side].rotation.x -= 0.14 * relaxed
	_shoulders[1].rotation.x -= strike * (1.51 if not guardian else 1.17)
	_shoulders[1].rotation.z += strike * 0.75
	_elbows[1].rotation.x -= strike * 0.54
	_shoulders[0].rotation.x -= bow * 1.05 + guard * 0.88
	_shoulders[1].rotation.x -= bow * 0.45 + casting * 0.83
	_elbows[1].rotation.x -= bow * 0.55 + casting * 0.27
	_shoulders[1].rotation.x -= guard * 0.57
	_torso.rotation = Vector3((0.28 if is_shade and not guardian else 0.025) + absf(swing) * 0.051 + strike * 0.16 - hit * 0.23,
		swing * 0.075 + strike * 0.42 + hit * 0.28, breathing * 0.021 - strike * 0.13)
	_head.rotation = Vector3(-_torso.rotation.x * 0.51, relaxed * 0.066 * sin(_time * 1.57), -0.083 if is_shade and not guardian else 0.013)
	_costume.position.y = absf(swing) * 0.031 + breathing * 0.010 - guard * 0.037
	if _cloak != null:
		_cloak.rotation.x = swing * 0.065 - _stride * 0.19 + breathing * 0.021
		_cloak.rotation.z = swing * 0.09


func _pulse(action: StringName, length: float) -> float:
	if _pose != action or _pose_age >= length:
		return 0.0
	return sin(PI * pow(_pose_age / length, 0.66))
