extends NavigationRegion3D

const MAIN_TRAIL := [
	Vector3(-26, 0, 0), Vector3(-19, 0, 0), Vector3(-13, 0, 0.8), Vector3(-7, 0, 0),
	Vector3(0, 0, 1.3), Vector3(7, 0, 2.8), Vector3(14, 0, 0), Vector3(25.1, 0, -3.2)
]
const NORTH_TRAIL := [
	Vector3(-13, 0, 0.8), Vector3(-9, 0, -4.5), Vector3(-3, 0, -8.0), Vector3(5, 0, -9.0),
	Vector3(10, 0, -9.0), Vector3(16, 0, -7.0), Vector3(22.0, 0, -3.2)
]

const Shape := preload("res://art/geometry.gd")
const TideShader := preload("res://art/tidal_water.gdshader")

var _rng := RandomNumberGenerator.new()
var _earth := Shape.ground(Color("#233b34"), Color("#586953"))
var _basalt := Shape.stone(Color("#4b5355"), Vector2(1.0, 0.53), 0.38, 0.73, 0.26)
var _ruin := Shape.stone(Color("#77766b"), Vector2(0.84, 0.39), 0.42, 0.74, 0.83)
var _bark := Shape.stone(Color("#484038"), Vector2(0.19, 2.4), 0.3, 0.55, 0.12)
var _foliage := _needle_material()
var _rune := Shape.material(Color("#6da99b"), 0.48, 0.3)


func _ready() -> void:
	_rng.seed = 192307
	var ground := _block(Vector3(0, -0.3, 0), Vector3(52, 0.6, 34), _earth)
	ground.add_to_group(&"prototype_ground")
	ground.name = &"BasinFloor"
	_trail(MAIN_TRAIL, 1.35)
	_trail(NORTH_TRAIL, 1.0)

	var water := PlaneMesh.new()
	water.size = Vector2(92, 72)
	var tide := ShaderMaterial.new()
	tide.shader = TideShader
	tide.set_shader_parameter(&"deep_water", Color("#20363a"))
	tide.set_shader_parameter(&"crest", Color("#59706d"))
	tide.set_shader_parameter(&"shore", Vector2(26.0, 17.0))
	tide.set_shader_parameter(&"coast_foam", 0.62)
	_mesh(self, water, tide, Vector3(0, -0.47, 0))

	# Hand placed landmarks anchor both routes.
	_block(Vector3(-2, 0.2, -6.1), Vector3(2.6, 0.4, 1.9), _basalt)
	var stone := _block(Vector3(-2.2, 1.48, -6.15), Vector3(0.9, 2.56, 1.25), _ruin)
	stone.rotation.y = 0.16
	Shape.ring(stone, Vector3(0, 0.35, 0.65), 0.27, 0.04, _rune, Vector3(PI / 2.0, 0, 0))
	Shape.rod(stone, Vector3(0, -0.28, 0.65), Vector3(0, 0.31, 0.65), 0.021, _rune)
	Shape.box(stone, Vector3(0, 1.28, 0), Vector3(0.63, 0.12, 0.88), _basalt).rotation.z = 0.14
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
	for piece in range(9):
		var angle := (float(piece) + 0.5) * PI / 9.0
		var point := gateway + Vector3(0, 3.03 + sin(angle) * 2.04, cos(angle) * 2.04)
		var arch_stone := Shape.box(self, point, Vector3(1.55, 0.66, 0.69), _ruin)
		arch_stone.rotation.x = angle - PI / 2.0
	Shape.box(self, gateway + Vector3(0, 5.15, 0), Vector3(1.69, 0.81, 0.48), _basalt)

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
	_coastal_scrub()
	_rocky_shore()


func _needle_material() -> StandardMaterial3D:
	var finish := Shape.material(Color.WHITE)
	finish.vertex_color_use_as_albedo = true
	finish.cull_mode = BaseMaterial3D.CULL_DISABLED
	return finish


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
	var material := Shape.ground(Color("#514c40"), Color("#8d8266"), true)
	var ribbon := SurfaceTool.new()
	ribbon.begin(Mesh.PRIMITIVE_TRIANGLES)
	for index in range(points.size() - 1):
		var a: Vector3 = points[index]
		var b: Vector3 = points[index + 1]
		var a_dir: Vector3 = points[index + 1] - points[maxi(index - 1, 0)]
		var b_dir: Vector3 = points[mini(index + 2, points.size() - 1)] - points[index]
		var left := a_dir.normalized().cross(Vector3.UP) * half_width
		var right := b_dir.normalized().cross(Vector3.UP) * half_width
		var positions := [a + left, a - left, b + right, a - left, b - right, b + right]
		var across := [0.0, 1.0, 0.0, 1.0, 1.0, 0.0]
		for vertex in range(6):
			ribbon.set_uv(Vector2(index, across[vertex]))
			ribbon.set_normal(Vector3.UP)
			ribbon.add_vertex(positions[vertex] + Vector3.UP * 0.016)
	_mesh(self, ribbon.commit(), material, Vector3.ZERO)


func _tree(point: Vector3) -> void:
	var height := _rng.randf_range(3.2, 5.5)
	var trunk := _block(point + Vector3.UP * height * 0.21, Vector3(0.32, height * 0.42, 0.32), _bark)
	trunk.rotate_y(_rng.randf_range(-0.5, 0.5))
	Shape.cylinder(trunk, Vector3(0, height * 0.09, 0), 0.056, 0.22, height * 0.55, _bark, 8)
	var crown := SurfaceTool.new()
	crown.begin(Mesh.PRIMITIVE_TRIANGLES)
	var lean := Vector3(_rng.randf_range(-0.13, 0.27), 0, _rng.randf_range(-0.2, 0.28))
	for tier in range(5):
		var y := (0.32 + tier * 0.127) * height
		var spread := height * (0.272 - tier * 0.042)
		var top := point + Vector3.UP * (y + height * 0.26) + lean * tier
		var rim: Array[Vector3] = []
		for branch in range(16):
			var angle := float(branch) * TAU / 16.0 + tier * 0.24
			var radius := spread * (0.56 if branch % 2 else _rng.randf_range(0.86, 1.12))
			rim.append(point + Vector3(cos(angle) * radius, y + _rng.randf_range(-0.12, 0.13), sin(angle) * radius) + lean * tier)
		for branch in range(rim.size()):
			var outer := rim[branch]
			var next := rim[(branch + 1) % rim.size()]
			var color := Color("#264039").lerp(Color("#607160"), _rng.randf_range(0.15, 0.72))
			crown.set_color(color.lightened(0.08))
			crown.add_vertex(top)
			crown.set_color(color)
			crown.add_vertex(next)
			crown.set_color(color.darkened(0.13))
			crown.add_vertex(outer)
	crown.generate_normals()
	_mesh(self, crown.commit(), _foliage, Vector3.ZERO)


func _coastal_scrub() -> void:
	var blades := SurfaceTool.new()
	blades.begin(Mesh.PRIMITIVE_TRIANGLES)
	for tuft in range(170):
		var x := _rng.randf_range(-24.6, 24.7)
		var z := _rng.randf_range(4.9, 15.6)
		if tuft % 2 == 0:
			z = -z - 0.4
		var base := Vector3(x, 0.02, z)
		for blade in range(5):
			var angle := _rng.randf() * TAU
			var direction := Vector3(cos(angle), 0, sin(angle))
			var root := base + direction * _rng.randf_range(0.03, 0.27)
			var spread := _rng.randf_range(0.015, 0.035)
			var height := _rng.randf_range(0.20, 0.62)
			blades.set_color(Color("#374737"))
			blades.add_vertex(root + direction.cross(Vector3.UP) * spread)
			blades.add_vertex(root - direction.cross(Vector3.UP) * spread)
			blades.set_color(Color("#828368"))
			blades.add_vertex(root + Vector3.UP * height + direction * height * 0.28)
	blades.generate_normals()
	_mesh(self, blades.commit(), _foliage, Vector3.ZERO)


func _rocky_shore() -> void:
	var shore := SurfaceTool.new()
	shore.begin(Mesh.PRIMITIVE_TRIANGLES)
	for side: float in [-1.0, 1.0]:
		_add_shore(shore, Vector3(26.0 * side, 0, 0), Vector3(0, 0, side), Vector3(side, 0, 0), 17.0)
		_add_shore(shore, Vector3(0, 0, 17.0 * side), Vector3(-side, 0, 0), Vector3(0, 0, side), 26.0)
	shore.generate_normals()
	_mesh(self, shore.commit(), _basalt, Vector3.ZERO)


func _add_shore(shore: SurfaceTool, center: Vector3, tangent: Vector3, outward: Vector3, half: float) -> void:
	var previous_inner := center - tangent * half - outward * 0.14 + Vector3.DOWN * 0.02
	var previous_outer := previous_inner + outward * 1.15 + Vector3.DOWN * 0.58
	var segments := ceili(half * 1.42)
	for segment in range(1, segments + 1):
		var along := lerpf(-half, half, float(segment) / segments)
		var inner := center + tangent * along - outward * 0.14 + Vector3.DOWN * 0.02
		var point := inner + outward * _rng.randf_range(0.70, 2.40) + Vector3.DOWN * _rng.randf_range(0.52, 0.71)
		for vertex: Vector3 in [previous_inner, previous_outer, inner, inner, previous_outer, point]:
			shore.add_vertex(vertex)
		if segment % 3 == 0:
			_rock(inner + outward * 0.45 + Vector3.DOWN * 0.20, true)
		previous_inner = inner
		previous_outer = point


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
