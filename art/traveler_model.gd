extends Node3D

const Shape := preload("res://art/geometry.gd")

@export var is_shade := false
@export var guardian := false
var _feet: Array[Node3D] = []
var _arms: Array[Node3D] = []
var _last_position: Vector3
var _phase := 0.0
var _stride := 0.0
var _costume: Node3D
var _cloth: StandardMaterial3D
var _trim: StandardMaterial3D
var _body: StandardMaterial3D
var _leather := Shape.material(Color("#372c29"))
var _metal := Shape.material(Color("#795c44"), 0.48, 0.54)
var _ink := Shape.material(Color("#181719"))


func _ready() -> void:
	_last_position = global_position
	_cloth = Shape.material(Color("#56303b") if is_shade else Color("#8f4039"))
	_cloth.cull_mode = BaseMaterial3D.CULL_DISABLED
	_trim = Shape.material(Color("#401f31") if is_shade else Color("#592d2c"))
	_body = Shape.material(Color("#332a35") if is_shade else Color("#31393d"))
	_costume = Node3D.new()
	add_child(_costume)
	_build_body()
	_build_hood()
	if guardian:
		_build_guardian_armor()


func _build_guardian_armor() -> void:
	var copper := Shape.material(Color("#9e8760"), 0.53, 0.55)
	var enamel := Shape.material(Color("#41605e"), 0.48, 0.43)
	var lens := Shape.material(Color("#9ae3cb"), 0.37, 0.13)
	lens.emission_enabled = true
	lens.emission = Color("#589582")
	lens.emission_energy_multiplier = 0.75
	Shape.box(_costume, Vector3(0, 1.18, -0.16), Vector3(0.39, 0.44, 0.15), enamel)
	Shape.ring(_costume, Vector3(0, 1.21, -0.255), 0.17, 0.047, copper, Vector3(PI / 2.0, 0, 0))
	Shape.sphere(_costume, Vector3(0, 1.21, -0.28), Vector3(0.12, 0.12, 0.068), lens)
	for side: float in [-1, 1]:
		Shape.box(_costume, Vector3(side * 0.32, 1.38, 0.015), Vector3(0.27, 0.113, 0.28), copper).rotation.z = -side * 0.20
		Shape.rod(_costume, Vector3(side * 0.13, 1.73, -0.13), Vector3(side * 0.23, 2.08, -0.10), 0.043, copper)
	Shape.rod(_arms[1], Vector3(0.07, -0.82, -0.16), Vector3(0.06, 0.34, -0.20), 0.026, copper)
	Shape.ring(_arms[1], Vector3(0.06, 0.35, -0.20), 0.13, 0.037, copper, Vector3(PI / 2.0, 0, 0))


func _process(delta: float) -> void:
	var pace := global_position.distance_to(_last_position) / maxf(delta, 0.0001)
	_last_position = global_position
	if not is_visible_in_tree():
		return
	_stride = move_toward(_stride, 1.0 if pace > 0.40 and pace < 16.0 else 0.0, delta * 8.0)
	_phase += delta * (6.0 if is_shade else 10.0) if _stride > 0.025 else 0.0
	var swing := sin(_phase) * _stride
	for side in range(2):
		var angle := swing * (1.0 if side == 0 else -1.0)
		_feet[side].rotation.x = angle * 0.39
		_arms[side].rotation.x = -angle * 0.27
	_costume.position.y = absf(swing) * 0.047


func _build_body() -> void:
	var spine := Shape.sphere(_costume, Vector3(0, 1.10, 0.015), Vector3(0.56, 0.70, 0.39), _body)
	spine.rotation.x = 0.30 if is_shade else 0.06
	Shape.sphere(_costume, Vector3(0, 0.82, 0), Vector3(0.52, 0.34, 0.38), _trim)
	Shape.cylinder(_costume, Vector3(0, 0.96, 0), 0.246, 0.25, 0.10, _leather).scale.z = 0.80
	Shape.box(_costume, Vector3(0.035, 0.96, -0.212), Vector3(0.135, 0.09, 0.040), _metal)
	for side: float in [-1.0, 1.0]:
		var leg := _pivot(_costume, Vector3(side * 0.141, 0.77, 0))
		_feet.append(leg)
		Shape.cylinder(leg, Vector3(0, -0.25, 0), 0.123, 0.083, 0.55, _body)
		Shape.cylinder(leg, Vector3(0, -0.57, 0), 0.093, 0.081, 0.30, _leather)
		Shape.sphere(leg, Vector3(0, -0.70, -0.064), Vector3(0.19, 0.14, 0.29), _leather)
		var arm := _pivot(_costume, Vector3(side * 0.255, 1.34, -0.01))
		_arms.append(arm)
		Shape.sphere(arm, Vector3(side * 0.05, -0.071, 0), Vector3(0.25, 0.31, 0.29), _cloth)
		Shape.rod(arm, Vector3(side * 0.065, -0.10, 0.01), Vector3(side * 0.117, -0.33, -0.035), 0.088, _body)
		Shape.rod(arm, Vector3(side * 0.117, -0.32, -0.035), Vector3(side * 0.13, -0.55, -0.14 if is_shade else -0.08), 0.069, _leather)
		Shape.sphere(arm, Vector3(side * 0.13, -0.55, -0.14 if is_shade else -0.08), Vector3(0.104, 0.15, 0.11), _trim if is_shade else _leather)
		if not is_shade:
			Shape.box(arm, Vector3(side * 0.131, -0.36, -0.075), Vector3(0.10, 0.15, 0.09), _metal)
	if not is_shade:
		Shape.box(_costume, Vector3(-0.253, 0.86, 0.12), Vector3(0.23, 0.27, 0.25), _leather).rotation.z = -0.19
		Shape.box(_costume, Vector3(-0.272, 0.963, 0.12), Vector3(0.22, 0.062, 0.262), _metal).rotation.z = -0.19
		Shape.box(_costume, Vector3(0.13, 1.03, 0.205), Vector3(0.27, 0.38, 0.21), _leather).rotation.z = 0.14
	_build_cloak()


func _build_hood() -> void:
	var head := _pivot(_costume, Vector3(0.02, 1.57 if is_shade else 1.62, -0.15 if is_shade else -0.033))
	head.rotation.z = -0.16 if is_shade else 0.035
	Shape.sphere(head, Vector3(0, 0.03, 0.031), Vector3(0.445, 0.51, 0.436), _cloth)
	Shape.sphere(head, Vector3(0, -0.012, -0.138), Vector3(0.288, 0.328, 0.190), _ink)
	var face := Shape.material(Color("#bba26e") if is_shade else Color("#95765e"), 0.53, 0.44 if is_shade else 0.0)
	Shape.sphere(head, Vector3(0, -0.041, -0.196), Vector3(0.225, 0.25, 0.123), face)
	for side: float in [-1.0, 1.0]:
		Shape.sphere(head, Vector3(side * 0.049, 0.009, -0.249), Vector3(0.066, 0.032, 0.022), _ink)
	Shape.sphere(head, Vector3(0, -0.049, -0.236), Vector3(0.069, 0.10, 0.07), face)
	Shape.sphere(_costume, Vector3(0.132, 1.327, -0.237), Vector3(0.103, 0.105, 0.055), _metal)


func _build_cloak() -> void:
	var cloth := SurfaceTool.new()
	cloth.begin(Mesh.PRIMITIVE_TRIANGLES)
	for strip in range(23):
		var a := float(strip) / 23.0
		var b := float(strip + 1) / 23.0
		for row in range(5):
			var upper := float(row) / 5.0
			var lower := float(row + 1) / 5.0
			for corner: Vector2 in [Vector2(a, upper), Vector2(b, upper), Vector2(a, lower), Vector2(b, upper), Vector2(b, lower), Vector2(a, lower)]:
				var fall := corner.y
				var angle := lerpf(-2.01, 2.01, corner.x)
				var folds := sin(corner.x * 47.0) * (0.017 + fall * 0.046)
				var hem := (0.17 if is_shade else 0.09) * sin(corner.x * 154.0) * pow(fall, 5)
				var width := lerpf(0.27, 0.49, fall) + folds
				cloth.add_vertex(Vector3(
					sin(angle) * width + fall * fall * 0.10,
					1.39 - fall * (1.21 if is_shade else 0.98) + hem,
					cos(angle) * (0.24 + fall * 0.14 + folds) + fall * 0.093
				))
	cloth.generate_normals()
	Shape.mesh(_costume, cloth.commit(), _cloth, Vector3.ZERO)


func _pivot(parent: Node3D, point: Vector3) -> Node3D:
	var pivot := Node3D.new()
	pivot.position = point
	parent.add_child(pivot)
	return pivot
