extends Node3D

const Shape := preload("res://art/geometry.gd")
const Form := preload("res://art/characters/character_forms.gd")
const Costume := preload("res://art/characters/character_costumes.gd")

@export var is_shade := false
@export var guardian := false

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
var _cloth: ShaderMaterial
var _trim: ShaderMaterial
var _body: ShaderMaterial
var _plate: ShaderMaterial
var _brass: ShaderMaterial
var _steel := Form.finish("#858c87", "#464b48", 0.69, 0.41, 0.43)
var _leather := Form.finish("#604532", "#312822", 0.0, 0.70, 0.77)
var _ink := Shape.material(Color("#171a1a"))
var _lens := Shape.material(Color("#a5e1ca"), 0.34)


func _ready() -> void:
	_last_position = global_position
	_cloth = Form.finish("#443843", "#392d39", 0.0, 0.63) if is_shade else Form.finish("#9b4e40", "#743b34", 0.0, 0.53)
	_trim = Form.finish("#675848", "#3b332b") if is_shade else Form.finish("#987752", "#664c35")
	_body = Form.finish("#4a4b4c", "#292f30", 0.21, 0.63) if guardian else (
		Form.finish("#333338", "#27262c") if is_shade else Form.finish("#42585a", "#384b4d"))
	if is_shade:
		_leather = Form.finish("#48413d", "#332c2c") if not guardian else Form.finish("#4d4b3b", "#333831", 0.09, 0.58)
	_brass = Form.finish("#ae8855", "#68533d", 0.55, 0.40, 0.52)
	_plate = Form.finish("#ad8957", "#476a61", 0.63, 0.70, 0.53)
	_lens.emission_enabled = true
	_lens.emission = Color("#589985")
	_lens.emission_energy_multiplier = 0.79
	_costume = Form.pivot(self, Vector3.ZERO)
	_torso = Form.pivot(_costume, Vector3(0, 0.97, 0))
	_head = Form.pivot(_torso, Vector3(0, 0.69 if is_shade else 0.71, -0.024))
	_build_core()
	_build_limbs()
	if guardian:
		_guardian()
	elif is_shade:
		_shade()
	else:
		_wanderer()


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
	_shoulders[0].rotation.x -= guard * 0.88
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


func _build_core() -> void:
	var broad := 1.17 if guardian else (0.9 if is_shade else 1.0)
	Form.loft(_costume, Vector3.ZERO, [
		Vector4(0.74, 0.148 * broad, 0.116, 0.008), Vector4(0.83, 0.192 * broad, 0.142, 0.008),
		Vector4(0.96, 0.188 * broad, 0.137, 0)
	], _body)
	Form.loft(_torso, Vector3.ZERO, [
		Vector4(-0.02, 0.179 * broad, 0.121, 0.011),
		Vector4(0.095, 0.188 * broad, 0.133, -0.005),
		Vector4(0.267, 0.248 * broad, 0.156, 0.006),
		Vector4(0.42, 0.271 * broad, 0.14, 0.017),
		Vector4(0.484, 0.176 * broad, 0.103, 0.018),
		Vector4(0.52, 0.102, 0.083, 0.012),
		Vector4(0.59, 0.094, 0.075, 0.016)
	], _body)
	Form.loft(_torso, Vector3.ZERO, [
		Vector4(-0.026, 0.192 * broad, 0.143, 0.0), Vector4(0.031, 0.198 * broad, 0.147, 0)
	], _leather, 14)
	var buckle := PackedVector2Array([Vector2(-0.060, 0.036), Vector2(0.058, 0.036), Vector2(0.059, -0.034), Vector2(-0.063, -0.034)])
	Form.plate(_torso, Vector3(0.032, 0.004, -0.155), buckle, 0.024, _brass)


func _build_limbs() -> void:
	var broad := 1.22 if guardian else (0.92 if is_shade else 1.0)
	for side: float in [-1, 1]:
		var hip := Form.pivot(_costume, Vector3(side * 0.145 * broad, 0.81, 0))
		var knee := Form.pivot(hip, Vector3(side * 0.025, -0.392, -0.018))
		_hips.append(hip)
		_knees.append(knee)
		Form.loft(hip, Vector3.ZERO, [
			Vector4(-0.42, 0.084 * broad, 0.087, -0.016), Vector4(-0.23, 0.106 * broad, 0.104, 0.012),
			Vector4(-0.07, 0.128 * broad, 0.121, 0.015), Vector4(0.027, 0.113 * broad, 0.11, 0.011)
		], _body, 10)
		Form.loft(knee, Vector3.ZERO, [
			Vector4(-0.42, 0.107 * broad, 0.175, -0.068), Vector4(-0.36, 0.106 * broad, 0.17, -0.057),
			Vector4(-0.274, 0.073 * broad, 0.084, -0.011), Vector4(-0.10, 0.091 * broad, 0.10, 0.012),
			Vector4(-0.023, 0.092 * broad, 0.097, 0)
		], _leather, 10)
		Form.loft(knee, Vector3.ZERO, [
			Vector4(-0.419, 0.109 * broad, 0.174, -0.065), Vector4(-0.389, 0.110 * broad, 0.176, -0.065)
		], _ink, 10)
		var upper := Form.pivot(_torso, Vector3(side * 0.243 * broad, 0.402, 0.015))
		var elbow := Form.pivot(upper, Vector3(side * 0.097, -0.257, 0.006))
		_shoulders.append(upper)
		_elbows.append(elbow)
		Shape.rod(upper, Vector3.ZERO, Vector3(side * 0.10, -0.274, 0.010), 0.100 * broad, _body)
		Form.loft(elbow, Vector3(side * 0.026, 0, 0), [
			Vector4(-0.23, 0.055 * broad, 0.055, -0.058), Vector4(-0.15, 0.076 * broad, 0.080, -0.029),
			Vector4(-0.058, 0.089 * broad, 0.084, -0.019), Vector4(0.03, 0.083 * broad, 0.077, 0)
		], _leather, 10)
		Shape.sphere(elbow, Vector3(side * 0.031, -0.265, -0.050), Vector3(0.111 * broad, 0.138, 0.105), _leather)
		Shape.sphere(elbow, Vector3(0, -0.232, -0.103), Vector3(0.064, 0.101, 0.061), _leather)


func _wanderer() -> void:
	Costume.hood(_head, _cloth, _trim, false)
	_human_face()
	_cloak = Costume.cloak(Form.pivot(_torso, Vector3(0, 0.48, 0.065)), _cloth, _trim, false)
	Form.loft(_torso, Vector3.ZERO, [
		Vector4(0.364, 0.242, 0.146, -0.021), Vector4(0.432, 0.253, 0.152, -0.025),
		Vector4(0.525, 0.119, 0.112, -0.026)
	], _cloth, 14)
	for strip in range(3):
		var at := Vector3(-0.127 + strip * 0.026, 0.342 - strip * 0.062, -0.155)
		Shape.rod(_torso, at, at + Vector3(0.12, -0.011, -0.014), 0.0092, _trim)
	Form.plate(_torso, Vector3(0.114, 0.370, -0.181), PackedVector2Array([
		Vector2(-0.042, 0.031), Vector2(0.028, 0.042), Vector2(0.038, -0.027), Vector2(-0.016, -0.043)
	]), 0.027, _brass)
	Shape.rod(_torso, Vector3(-0.188, 0.43, -0.11), Vector3(0.117, 0.05, -0.156), 0.028, _leather)
	Form.plate(_shoulders[1], Vector3(0.055, -0.068, -0.048), PackedVector2Array([
		Vector2(-0.108, 0.100), Vector2(0.076, 0.091), Vector2(0.145, -0.022), Vector2(0.095, -0.149),
		Vector2(-0.046, -0.136), Vector2(-0.107, -0.048)
	]), 0.101, _steel)
	for index in range(2):
		_bracer(_elbows[index], _brass if index == 0 else _steel)
		Shape.rod(_knees[index], Vector3(-0.074, -0.097, -0.078), Vector3(0.080, -0.108, -0.077), 0.015, _trim)
	Costume.padded_pack(_costume, _leather, _body, _brass)
	var pouch := Form.loft(_costume, Vector3(0.235, 0.879, 0.014), [
		Vector4(-0.16, 0.070, 0.103, 0.021), Vector4(-0.085, 0.099, 0.121, 0.029),
		Vector4(0.046, 0.087, 0.094, 0.011), Vector4(0.084, 0.071, 0.079, 0.006)
	], _leather, 10)
	pouch.rotation.z = -0.16
	Costume.studs(pouch, [Vector3(0.024, -0.008, -0.080)], _brass, 0.028)
	_sheathed = Form.pivot(_costume, Vector3(-0.237, 0.87, 0.043))
	_sheathed.rotation = Vector3(-0.38, 0.03, 0.35)
	Form.loft(_sheathed, Vector3.ZERO, [
		Vector4(-0.67, 0.020, 0.019, 0), Vector4(-0.52, 0.043, 0.032, 0), Vector4(0, 0.048, 0.037, 0)
	], _leather, 8)
	Shape.rod(_sheathed, Vector3(-0.078, 0.012, 0), Vector3(0.078, 0.012, 0), 0.023, _brass)
	Shape.cylinder(_sheathed, Vector3(0, 0.071, 0), 0.024, 0.028, 0.114, _ink, 9)
	Shape.sphere(_sheathed, Vector3(0, 0.13, 0), Vector3(0.053, 0.058, 0.056), _brass)
	_weapon = Costume.blade(_elbows[1], Vector3(0.042, -0.265, -0.135), _steel, _leather, _brass)
	_weapon.rotation = Vector3(-1.95, 0.18, 0.28)
	_weapon.hide()


func _human_face() -> void:
	var skin := Form.finish("#a98366", "#7b5947", 0.0, 0.32, 0.80)
	var shadow := Form.finish("#65504a", "#3b3230", 0.0, 0.5)
	var eye := Shape.material(Color("#9e947a"))
	Form.loft(_head, Vector3.ZERO, [
		Vector4(-0.153, 0.065, 0.051, -0.084), Vector4(-0.119, 0.103, 0.066, -0.077),
		Vector4(-0.057, 0.116, 0.078, -0.068), Vector4(0.035, 0.124, 0.085, -0.056),
		Vector4(0.12, 0.112, 0.068, -0.049), Vector4(0.152, 0.079, 0.055, -0.031)
	], skin, 18)
	for side: float in [-1, 1]:
		var slant: Vector3 = Vector3(side * 0.048, 0.015, -0.139)
		var socket := Shape.sphere(_head, slant, Vector3(0.060, 0.024, 0.024), shadow)
		socket.rotation.z = side * 0.11
		Shape.sphere(_head, slant + Vector3(0, -0.000, -0.010), Vector3(0.037, 0.011, 0.008), eye)
		Shape.sphere(_head, slant + Vector3(0, -0.000, -0.016), Vector3(0.013, 0.015, 0.007), _ink)
		Shape.rod(_head, Vector3(side * 0.024, 0.042, -0.157), Vector3(side * 0.080, 0.044, -0.132), 0.010, shadow)
	var bridge := PackedVector2Array([Vector2(0, 0.058), Vector2(0.030, -0.021), Vector2(0.024, -0.054), Vector2(-0.026, -0.056), Vector2(-0.029, -0.023)])
	Form.plate(_head, Vector3(0, 0.015, -0.138), bridge, 0.045, skin)
	Shape.rod(_head, Vector3(-0.034, -0.087, -0.146), Vector3(0.033, -0.085, -0.147), 0.006, shadow)
	var scarf := Form.finish("#714840", "#523732")
	Form.loft(_head, Vector3.ZERO, [
		Vector4(-0.226, 0.103, 0.074, -0.025), Vector4(-0.166, 0.139, 0.099, -0.046),
		Vector4(-0.116, 0.121, 0.101, -0.049)
	], scarf, 14)
	Shape.rod(_head, Vector3(-0.104, -0.113, -0.112), Vector3(0.078, -0.132, -0.131), 0.006, _trim)


func _bracer(parent: Node3D, material: Material) -> void:
	Form.plate(parent, Vector3(0.025, -0.107, -0.089), PackedVector2Array([
		Vector2(-0.069, 0.087), Vector2(0.064, 0.088), Vector2(0.055, -0.065),
		Vector2(0.010, -0.111), Vector2(-0.035, -0.084)
	]), 0.046, material)
	Costume.studs(parent, [Vector3(-0.018, -0.057, -0.131), Vector3(0.065, -0.052, -0.134), Vector3(0.031, -0.161, -0.132)], _brass, 0.027)


func _shade() -> void:
	_head.position.z = -0.105
	_head.position.y += 0.052
	Costume.hood(_head, _cloth, _trim, true)
	_cloak = Costume.cloak(Form.pivot(_torso, Vector3(0, 0.49, 0.045)), _cloth, _trim, true)
	var mask := Form.finish("#a4a493", "#656c61", 0.04, 0.58, 0.89)
	Form.plate(_head, Vector3(0, 0, -0.096), PackedVector2Array([
		Vector2(-0.103, 0.137), Vector2(0.100, 0.140), Vector2(0.110, 0.027), Vector2(0.075, -0.075),
		Vector2(0.016, -0.178), Vector2(-0.043, -0.141), Vector2(-0.091, -0.057)
	]), 0.106, mask)
	for side: float in [-1, 1]:
		Shape.sphere(_head, Vector3(side * 0.047, 0.026, -0.189), Vector3(0.057, 0.034, 0.038), _ink).rotation.z = side * 0.23
		Shape.rod(_head, Vector3(side * 0.081, 0.101, -0.141), Vector3(side * 0.040, -0.073, -0.163), 0.0048, _brass)
	Shape.ring(_torso, Vector3(-0.025, 0.343, -0.169), 0.081, 0.020, _brass, Vector3(PI / 2.0, 0, 0.32))
	for index in range(3):
		Shape.ring(_torso, Vector3(-0.087 - index * 0.061, 0.294 - index * 0.034, -0.15),
			0.035, 0.010, _brass, Vector3(PI / 2.0, 0.43 * (index % 2), 0.42))
	_wrap_shade_limbs()
	_weapon = Form.pivot(_elbows[1], Vector3(0.050, -0.250, -0.10))
	Shape.rod(_weapon, Vector3.DOWN * 0.47, Vector3.UP * 0.48, 0.024, _leather)
	Form.plate(_weapon, Vector3(0, 0.44, 0), PackedVector2Array([
		Vector2(-0.026, 0.04), Vector2(0.018, 0.19), Vector2(0.205, 0.16),
		Vector2(0.25, 0.063), Vector2(0.15, 0.112), Vector2(0.042, 0.055), Vector2(0.03, -0.004)
	]), 0.036, _steel)
	_weapon.rotation = Vector3(-0.26, 0.31, 0.21)


func _wrap_shade_limbs() -> void:
	var wrap := Form.finish("#625c55", "#383639", 0.0, 0.62)
	for side in range(2):
		var upper := _hips[side]
		var flank := -1.0 if side == 0 else 1.0
		Form.plate(upper, Vector3(flank * 0.067, -0.058, -0.112), PackedVector2Array([
			Vector2(-0.148, 0.232), Vector2(0.141, 0.227), Vector2(0.099, -0.238),
			Vector2(0.051, -0.177), Vector2(-0.025, -0.363), Vector2(-0.112, -0.265)
		]), 0.041, _cloth).rotate_z(flank * 0.095)
		for index in range(3):
			var y := -0.033 - index * 0.067
			var tie := Shape.ring(_elbows[side], Vector3(flank * 0.029, y, -0.025), 0.091 - index * 0.008,
				0.016, wrap, Vector3(0.13, 0.0, flank * 0.13))
			tie.scale.z = 0.92
		Form.plate(_knees[side], Vector3(0, -0.177, -0.119), PackedVector2Array([
			Vector2(-0.087, 0.154), Vector2(0.082, 0.105), Vector2(0.050, -0.152),
			Vector2(0.013, -0.188), Vector2(-0.087, -0.101)
		]), 0.023, _cloth)
		for digit in range(3):
			var x := flank * 0.030 + (digit - 1) * 0.022
			Shape.rod(_elbows[side], Vector3(x, -0.283, -0.09), Vector3(x, -0.336 + digit * 0.005, -0.117), 0.009, wrap)


func _guardian() -> void:
	_head.position.y = 0.746
	Form.loft(_head, Vector3.ZERO, [
		Vector4(-0.150, 0.131, 0.111, 0.009), Vector4(-0.046, 0.156, 0.137, 0.003),
		Vector4(0.080, 0.171, 0.137, 0.021), Vector4(0.181, 0.127, 0.103, 0.022),
		Vector4(0.218, 0.077, 0.073, 0.044)
	], _plate, 10)
	Form.plate(_head, Vector3(0, 0, -0.121), PackedVector2Array([
		Vector2(-0.146, 0.133), Vector2(0.145, 0.133), Vector2(0.129, -0.066), Vector2(0.092, -0.152),
		Vector2(-0.086, -0.155), Vector2(-0.129, -0.067)
	]), 0.105, _brass)
	Shape.rod(_head, Vector3(-0.111, 0.044, -0.189), Vector3(0.111, 0.044, -0.189), 0.026, _ink)
	Shape.rod(_head, Vector3(-0.087, 0.048, -0.211), Vector3(0.087, 0.048, -0.211), 0.009, _lens)
	Shape.rod(_head, Vector3(0, 0.016, -0.22), Vector3(0, -0.100, -0.176), 0.013, _ink)
	for side: float in [-1, 1]:
		Shape.rod(_head, Vector3(side * 0.105, 0.108, 0.021), Vector3(side * 0.171, 0.244, 0.010), 0.040, _brass)
		Shape.rod(_head, Vector3(side * 0.170, 0.241, 0.010), Vector3(side * 0.128, 0.327, 0.016), 0.025, _brass)
	var backplate := Form.plate(_torso, Vector3(0, 0.23, 0.154), PackedVector2Array([
		Vector2(-0.225, 0.171), Vector2(0.225, 0.171), Vector2(0.232, 0.026),
		Vector2(0.160, -0.183), Vector2(-0.162, -0.181), Vector2(-0.232, 0.023)
	]), 0.109, _plate)
	backplate.rotation.y = PI
	for rib in range(4):
		var at := Vector3(0, 0.124 + rib * 0.064, 0.240 + rib * 0.004)
		Shape.rod(_torso, at + Vector3(-0.137, 0.0, -0.026), at + Vector3(0.138, 0.0, -0.026), 0.019, _brass)
	Form.plate(_torso, Vector3(0, 0.22, -0.154), PackedVector2Array([
		Vector2(-0.269, 0.23), Vector2(0.271, 0.23), Vector2(0.234, 0.021),
		Vector2(0.154, -0.174), Vector2(0, -0.197), Vector2(-0.158, -0.172), Vector2(-0.236, 0.025)
	]), 0.134, _plate)
	Shape.ring(_torso, Vector3(0, 0.275, -0.278), 0.127, 0.039, _brass, Vector3(PI / 2.0, 0, 0))
	Shape.sphere(_torso, Vector3(0, 0.272, -0.296), Vector3(0.174, 0.152, 0.081), _lens)
	for index in range(2):
		var side := -1.0 if index == 0 else 1.0
		for layer in range(3):
			var panel := Form.plate(_shoulders[index], Vector3(side * (0.071 + layer * 0.026), -0.061 - layer * 0.059, -0.069),
				PackedVector2Array([Vector2(-0.093, 0.115), Vector2(0.116, 0.098), Vector2(0.14, -0.036), Vector2(0.075, -0.086), Vector2(-0.087, -0.071)]), 0.088, _brass if layer == 0 else _plate)
			panel.rotation.z = -side * 0.19
		_bracer(_elbows[index], _plate)
		Form.plate(_hips[index], Vector3(side * 0.064, -0.153, -0.100), PackedVector2Array([
			Vector2(-0.066, 0.142), Vector2(0.071, 0.130), Vector2(0.105, 0.047), Vector2(0.079, -0.132), Vector2(-0.065, -0.151)
		]), 0.073, _plate)
		Shape.ring(_knees[index], Vector3(0, -0.033, -0.097), 0.087, 0.031, _brass, Vector3(PI / 2.0, 0, 0))
		Form.plate(_knees[index], Vector3(0.005, -0.189, -0.097), PackedVector2Array([
			Vector2(-0.108, 0.175), Vector2(0, 0.198), Vector2(0.102, 0.163), Vector2(0.073, -0.142), Vector2(-0.068, -0.154)
		]), 0.091, _plate)
		for slat in range(3):
			Shape.rod(_costume, Vector3(side * 0.075, 0.903 - slat * 0.057, -0.174), Vector3(side * 0.218, 0.914 - slat * 0.064, -0.113), 0.028, _brass if slat == 0 else _plate)
	_weapon = Form.pivot(_elbows[1], Vector3(0.082, -0.254, -0.119))
	Shape.rod(_weapon, Vector3.DOWN * 0.66, Vector3.UP * 0.61, 0.032, _brass)
	Shape.ring(_weapon, Vector3.UP * 0.63, 0.168, 0.036, _plate, Vector3(PI / 2.0, 0, 0))
	Shape.sphere(_weapon, Vector3.UP * 0.63, Vector3(0.151, 0.176, 0.14), _lens)
	_weapon.rotation = Vector3(-0.21, 0.14, 0.18)
