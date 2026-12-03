extends NavigationRegion3D

const MAIN_TRAIL := [
	Vector3(-26, 0, 0), Vector3(-19, 0, 0), Vector3(-13, 0, 0.8), Vector3(-7, 0, 0),
	Vector3(0, 0, 1.3), Vector3(7, 0, 2.8), Vector3(14, 0, 0), Vector3(25.1, 0, -3.2)
]
const NORTH_TRAIL := [
	Vector3(-13, 0, 0.8), Vector3(-9, 0, -4.5), Vector3(-3, 0, -8.0), Vector3(5, 0, -9.0),
	Vector3(10, 0, -9.0), Vector3(16, 0, -7.0), Vector3(22.0, 0, -3.2)
]

var _rng := RandomNumberGenerator.new()
var _earth := _material(Color("#465e56"))
var _basalt := _material(Color("#344247"))
var _ruin := _material(Color("#6d786a"))
var _bark := _material(Color("#473d3a"))
var _crown := _material(Color("#304f4c"))
var _needles := _material(Color("#40615b"))


func _ready() -> void:
	_rng.seed = 192307
	var ground := _block(Vector3(0, -0.3, 0), Vector3(52, 0.6, 34), _earth)
	ground.add_to_group(&"prototype_ground")
	ground.name = &"BasinFloor"
	_trail(MAIN_TRAIL, 1.35)
	_trail(NORTH_TRAIL, 1.0)

	var water := PlaneMesh.new()
	water.size = Vector2(92, 72)
	_mesh(self, water, _material(Color("#273e46")), Vector3(0, -0.47, 0))

	# Hand placed landmarks anchor both routes.
	_block(Vector3(-2, 0.2, -6.1), Vector3(2.6, 0.4, 1.9), _basalt)
	var stone := _block(Vector3(-2.2, 1.48, -6.15), Vector3(0.9, 2.56, 1.25), _ruin)
	stone.rotation.y = 0.16
	_mesh(stone, _box(Vector3(0.41, 0.05, 0.65)), _material(Color("#6da99b")), Vector3(0, 1.29, 0))
	for part: Vector3 in [Vector3(13, 0, -4.3), Vector3(14.55, 0, -4.3), Vector3(17.7, 0, -4.3)]:
		for course in range(2 if part.x < 14.0 else 3):
			var block := _block(part + Vector3(0, 0.29 + course * 0.57, 0), Vector3(1.48, 0.56, 0.69), _ruin)
			block.rotation.y = _rng.randf_range(-0.06, 0.06)
	for part: Vector3 in [Vector3(17.7, 0, -2.35), Vector3(17.7, 0, -3.3)]:
		_block(part + Vector3.UP * 0.28, Vector3(0.76, 0.55, 0.95), _basalt)

	# Observatory gate, open down the middle so the pass remains walkable.
	var gateway := Vector3(23, 0, -3.2)
	for side: float in [-1.0, 1.0]:
		var pier := gateway + Vector3(0, 0, side * 2.03)
		_block(pier + Vector3.UP * 0.24, Vector3(2.15, 0.48, 1.38), _basalt)
		for course in range(4):
			_block(pier + Vector3.UP * (0.79 + 0.63 * course), Vector3(1.7, 0.62, 1.04), _ruin)
		_block(pier + Vector3.UP * 3.13, Vector3(1.85, 0.28, 1.24), _basalt)
	_mesh(self, _box(Vector3(1.40, 0.75, 4.94)), _ruin, gateway + Vector3.UP * 3.65)
	_mesh(self, _box(Vector3(1.72, 0.17, 5.26)), _basalt, gateway + Vector3.UP * 4.08)

	for z in [-15.0, 15.0]:
		for x in [-23.0, -18.0, -12.0, -5.0, 1.0, 7.0, 13.0, 19.0, 24.0]:
			_tree(Vector3(x + _rng.randf_range(-0.9, 0.9), 0, z + _rng.randf_range(-0.8, 0.8)))
	for point: Vector3 in [
		Vector3(-21, 0, 5), Vector3(-17, 0, 5.5), Vector3(-15, 0, -4),
		Vector3(-19, 0, -8), Vector3(-12, 0, 7), Vector3(-7, 0, 9.5),
		Vector3(2.0, 0, 7), Vector3(6, 0, 8), Vector3(13, 0, 6), Vector3(20, 0, 8.5),
		Vector3(22, 0, -11.5), Vector3(22.7, 0, 10.1), Vector3(4.5, 0, -12.1)
	]:
		_tree(point)
	for index in range(38):
		var x := _rng.randf_range(-24.6, 24.6)
		var z := _rng.randf_range(4.7, 13.5)
		if index % 2 == 0:
			z = -z - 1.0
		_rock(Vector3(x, 0, z), index % 7 == 0)


func _material(color: Color) -> StandardMaterial3D:
	var material := StandardMaterial3D.new()
	material.albedo_color = color
	material.roughness = 0.94
	return material


func _box(dimensions: Vector3) -> BoxMesh:
	var mesh := BoxMesh.new()
	mesh.size = dimensions
	return mesh


func _mesh(parent: Node3D, model: Mesh, material: Material, point: Vector3) -> MeshInstance3D:
	var prop := MeshInstance3D.new()
	prop.mesh = model
	prop.material_override = material
	prop.position = point
	parent.add_child(prop)
	return prop


func _block(point: Vector3, dimensions: Vector3, material: Material) -> StaticBody3D:
	var body := StaticBody3D.new()
	body.position = point
	body.collision_mask = 0
	var collider := CollisionShape3D.new()
	var shape := BoxShape3D.new()
	shape.size = dimensions
	collider.shape = shape
	body.add_child(collider)
	_mesh(body, _box(dimensions), material, Vector3.ZERO)
	add_child(body)
	return body


func _trail(points: Array, half_width: float) -> void:
	var material := _material(Color("#777864"))
	material.cull_mode = BaseMaterial3D.CULL_DISABLED
	material.vertex_color_use_as_albedo = true
	var ribbon := SurfaceTool.new()
	ribbon.begin(Mesh.PRIMITIVE_TRIANGLES)
	for index in range(points.size() - 1):
		var a: Vector3 = points[index]
		var b: Vector3 = points[index + 1]
		var a_dir: Vector3 = points[index + 1] - points[maxi(index - 1, 0)]
		var b_dir: Vector3 = points[mini(index + 2, points.size() - 1)] - points[index]
		var left := a_dir.normalized().cross(Vector3.UP) * half_width
		var right := b_dir.normalized().cross(Vector3.UP) * half_width
		for point: Vector3 in [a + left, a - left, b + right, a - left, b - right, b + right]:
			ribbon.set_color(Color(0.98 if index % 2 else 1.0, 0.99, 0.97))
			ribbon.set_normal(Vector3.UP)
			ribbon.add_vertex(point + Vector3.UP * 0.014)
	_mesh(self, ribbon.commit(), material, Vector3.ZERO)


func _tree(point: Vector3) -> void:
	var height := _rng.randf_range(3.2, 5.5)
	var trunk := _block(point + Vector3.UP * height * 0.21, Vector3(0.38, height * 0.42, 0.38), _bark)
	trunk.rotate_y(_rng.randf_range(-0.5, 0.5))
	for tier in range(3):
		var cone := CylinderMesh.new()
		cone.top_radius = 0.08
		cone.bottom_radius = height * (0.25 - tier * 0.052)
		cone.height = height * 0.44
		cone.radial_segments = 6
		var foliage := _mesh(self, cone, _crown if tier == 0 else _needles, point + Vector3(0, height * (0.43 + tier * 0.17), 0))
		foliage.rotation.y = _rng.randf_range(-0.35, 0.35)


func _rock(point: Vector3, tall: bool) -> void:
	var stone := SphereMesh.new()
	var size := _rng.randf_range(0.2, 0.6) * (2.1 if tall else 1.0)
	stone.radius = size
	stone.height = size
	stone.radial_segments = 5
	stone.rings = 2
	var prop := _mesh(self, stone, _basalt, point + Vector3.UP * size * 0.24)
	prop.rotation = Vector3(0.2, _rng.randf(), 0.15)
	prop.scale = Vector3(1.35, 1.0, 0.82)
