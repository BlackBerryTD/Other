extends Node3D

const Shape := preload("res://art/geometry.gd")
const Wood := preload("res://art/saltwood.gdshader")

var _iron := Shape.material(Color("#302a26"), 0.60, 0.62)
var _bronze := Shape.material(Color("#825743"), 0.55, 0.55)
var _wood := ShaderMaterial.new()
var _stone := Shape.stone(Color("#555050"), Vector2(0.86, 0.38), 0.76, 0.38)
var _rope := Shape.material(Color("#88725b"))
var _cloth := Shape.material(Color("#623932"))
var _glass := Shape.material(Color("#f7b467"), 0.26)
var _crystal := Shape.material(Color("#4baba3"), 0.29, 0.22)


func _ready() -> void:
	_wood.shader = Wood
	_wood.set_shader_parameter(&"timber", Color("#574438"))
	_glass.emission_enabled = true
	_glass.emission = Color("#ff9735")
	_glass.emission_energy_multiplier = 0.7
	_crystal.emission_enabled = true
	_crystal.emission = Color("#45c9bf")
	_crystal.emission_energy_multiplier = 0.45
	_storehouse()
	_quay_fittings()
	_replace_landmarks()
	_rebuild_wall()


func _storehouse() -> void:
	# Behind the playable parapet.
	var corner := Vector3(-9.45, 0, -9.74)
	Shape.box(self, corner + Vector3(0, -0.5, -0.25), Vector3(5.1, 0.99, 2.98), _stone)
	Shape.box(self, corner + Vector3(0, 1.52, -0.24), Vector3(4.6, 3.04, 2.55), _stone)
	Shape.box(self, corner + Vector3(0, 3.13, -0.24), Vector3(4.85, 0.23, 2.9), _stone)
	Shape.box(self, corner + Vector3(0.42, 1.02, 1.06), Vector3(1.02, 2.04, 0.16), _wood)
	for side: float in [-1.0, 1.0]:
		Shape.box(self, corner + Vector3(0.42 + side * 0.59, 1.10, 1.16), Vector3(0.22, 2.2, 0.23), _stone)
	Shape.box(self, corner + Vector3(0.42, 2.22, 1.16), Vector3(1.4, 0.24, 0.26), _stone)
	Shape.ring(self, corner + Vector3(0.70, 1.06, 1.18), 0.095, 0.035, _bronze, Vector3(PI / 2.0, 0, 0))

	_cloth.cull_mode = BaseMaterial3D.CULL_DISABLED
	var fabric := SurfaceTool.new()
	fabric.begin(Mesh.PRIMITIVE_TRIANGLES)
	for strip in range(14):
		var a := float(strip) / 14.0
		var b := float(strip + 1) / 14.0
		for point: Vector2 in [Vector2(a, 0), Vector2(b, 0), Vector2(a, 1), Vector2(b, 0), Vector2(b, 1), Vector2(a, 1)]:
			var bottom := point.y
			fabric.add_vertex(corner + Vector3(
				-2.22 + point.x * 2.05,
				2.19 - bottom * (0.56 + 0.14 * sin(point.x * 60.0)) - 0.11 * sin(point.x * 13.0) * bottom,
				1.04 + bottom * 0.80
			))
	fabric.generate_normals()
	Shape.mesh(self, fabric.commit(), _cloth, Vector3.ZERO)
	_lamp(corner + Vector3(1.63, 2.35, 1.35))


func _quay_fittings() -> void:
	for x: float in [-9.6, -6.5, -2.95, 1.85, 5.3, 9.0]:
		Shape.box(self, Vector3(x, 0.00, 9.03), Vector3(0.27, 1.58, 0.19), _iron)
		Shape.ring(self, Vector3(x, -0.08, 9.18), 0.22, 0.071, _bronze, Vector3(PI / 2.0, 0, 0.13))
	for x: float in [-8.7, -7.65]:
		Shape.cylinder(self, Vector3(x, -0.32, 9.47), 0.22, 0.31, 2.33, _wood, 9)
		for wrap in range(4):
			Shape.ring(self, Vector3(x, 0.36 + wrap * 0.065, 9.47), 0.30, 0.08, _rope, Vector3(0.12, 0, 0))
	for step in range(4):
		Shape.box(self, Vector3(-2.0, -0.31 - step * 0.18, 8.98 + step * 0.38), Vector3(2.42, 0.26, 0.48), _stone)
	for x: float in [-7.0, 8.85]:
		_barrel(Vector3(x, 0, -7.58))
	_barrel(Vector3(9.68, 0, -7.53), 0.77)


func _barrel(point: Vector3, scale_factor: float = 1.0) -> void:
	var barrel := Node3D.new()
	barrel.position = point
	barrel.scale = Vector3.ONE * scale_factor
	add_child(barrel)
	Shape.cylinder(barrel, Vector3(0, 0.19, 0), 0.40, 0.33, 0.38, _wood, 10)
	Shape.cylinder(barrel, Vector3(0, 0.55, 0), 0.34, 0.40, 0.36, _wood, 10)
	for h: float in [0.12, 0.34, 0.62]:
		Shape.ring(barrel, Vector3(0, h, 0), 0.39 if h == 0.34 else 0.36, 0.036, _iron)


func _rebuild_wall() -> void:
	var wall := get_parent().get_node("NavigationRegion/FallenWall") as Node3D
	var limestone: Array[Material] = []
	for tint: Color in [Color("#615b55"), Color("#716962"), Color("#67645d"), Color("#5d5956")]:
		limestone.append(Shape.stone(tint, Vector2.ONE, 0.60, 0.54, 0.0))
	var rng := RandomNumberGenerator.new()
	rng.seed = 1523
	for course in range(4):
		var run := -3.74
		while run < 3.66:
			var length := minf(rng.randf_range(0.78, 1.38), 3.75 - run)
			if length < 0.17:
				break
			var height := 0.43
			if course == 3:
				height *= rng.randf_range(0.49, 1.09)
			var point := Vector3(rng.randf_range(-0.028, 0.028), -0.9 + course * 0.43 + height * 0.5, run + length * 0.5)
			var stone := Shape.box(wall, point, Vector3(rng.randf_range(0.86, 0.94), height - 0.038, length - 0.052), limestone[rng.randi_range(0, 3)])
			stone.rotation.y = rng.randf_range(-0.038, 0.038)
			run += length
	for fragment in range(14):
		var angle := rng.randf() * TAU
		var point := Vector3(0.39 * cos(angle), -0.85, rng.randf_range(-3.80, 3.80))
		var rubble := Shape.box(wall, point, Vector3(rng.randf_range(0.13, 0.33), 0.14, 0.22), limestone[fragment % limestone.size()])
		rubble.rotation = Vector3(0.26, angle, 0.15)


func _replace_landmarks() -> void:
	var region := get_parent().get_node("NavigationRegion") as Node3D
	var anchor := region.get_node("AshAnchor") as Node3D
	Shape.box(anchor, Vector3(0, -0.21, 0), Vector3(0.91, 1.76, 0.91), _stone)
	for offset: float in [-0.31, 0.31]:
		Shape.cylinder(anchor, Vector3(offset, 0.89, offset * 0.5), 0.10, 0.17, 0.83, _stone, 5)
	Shape.cylinder(anchor, Vector3(0, 1.03, 0), 0.11, 0.26, 0.67, _crystal, 6).rotation.z = 0.22
	Shape.ring(anchor, Vector3(0, 0.21, 0.49), 0.27, 0.035, _bronze, Vector3(PI / 2.0, 0, 0))
	Shape.rod(anchor, Vector3(0, -0.49, 0.47), Vector3(0, -0.10, 0.47), 0.022, _crystal)

	var lamp := region.get_node("HarborLantern") as Node3D
	Shape.box(lamp, Vector3(0, -0.71, 0), Vector3(0.52, 0.28, 0.52), _stone)
	Shape.cylinder(lamp, Vector3(0, 0.16, 0), 0.071, 0.115, 1.67, _iron)
	Shape.rod(lamp, Vector3(0, 0.95, 0), Vector3(-0.49, 0.88, 0), 0.050, _iron)
	Shape.ring(lamp, Vector3(-0.30, 0.83, 0), 0.21, 0.052, _iron, Vector3(PI / 2.0, 0, 0))
	var lantern := _lamp(lamp.position + Vector3(-0.49, 0.47, 0), false)
	lamp.get_node("LanternLight").position = lantern.position - lamp.position
	var bench := region.get_node("StoneBench") as Node3D
	Shape.box(bench, Vector3(0, 0.26, 0), Vector3(2.7, 0.19, 0.82), _stone)
	for side: float in [-0.98, 0.98]:
		Shape.box(bench, Vector3(side, -0.05, 0), Vector3(0.39, 0.58, 0.66), _stone)


func _lamp(point: Vector3, add_light: bool = true) -> Node3D:
	var lantern := Node3D.new()
	lantern.position = point
	add_child(lantern)
	Shape.cylinder(lantern, Vector3.ZERO, 0.185, 0.132, 0.37, _glass, 6)
	Shape.cylinder(lantern, Vector3(0, 0.25, 0), 0.042, 0.23, 0.16, _bronze, 6)
	Shape.cylinder(lantern, Vector3(0, -0.21, 0), 0.17, 0.092, 0.10, _bronze, 6)
	for corner in range(6):
		var side := Vector3(cos(corner * TAU / 6.0), 0, sin(corner * TAU / 6.0))
		Shape.rod(lantern, side * 0.198 + Vector3.UP * 0.17, side * 0.141 - Vector3.UP * 0.17, 0.018, _iron)
	if add_light:
		var light := OmniLight3D.new()
		light.light_color = Color("#ff9d59")
		light.light_energy = 2.4
		light.omni_range = 5.5
		lantern.add_child(light)
	return lantern
