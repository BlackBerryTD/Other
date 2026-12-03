extends RefCounted

const BARK := Color("#64574a")
const PALE_BARK := Color("#a49d88")
const NEEDLES := Color("#486753")
const LEAVES := Color("#849358")


static func fir(seed_value: int) -> ArrayMesh:
	var rng := RandomNumberGenerator.new()
	rng.seed = seed_value
	var mesh := _surface()
	var lean := Vector3(rng.randf_range(-0.31, 0.30), 0, rng.randf_range(-0.18, 0.21))
	var fork := Vector3.UP * 4.77 + lean
	_taper(mesh, Vector3.DOWN * 0.11, Vector3.UP * 0.34, 0.27, 0.19, BARK, 8)
	_taper(mesh, Vector3.UP * 0.34, Vector3(lean.x * 0.27, 2.45, lean.z * 0.27), 0.19, 0.097, BARK, 8)
	_taper(mesh, Vector3(lean.x * 0.27, 2.45, lean.z * 0.27), fork, 0.097, 0.022, BARK, 7)
	for root in range(5):
		var direction := _direction(root * TAU / 5.0 + rng.randf_range(-0.24, 0.24))
		_taper(mesh, Vector3.UP * 0.19, direction * rng.randf_range(0.35, 0.73) - Vector3.UP * 0.12, 0.14, 0.043, BARK.darkened(0.10), 5)

	for branch in range(27):
		var ratio := float(branch) / 27.0
		var height := 0.94 + ratio * 3.69
		var turn := branch * 2.39996 + rng.randf_range(-0.38, 0.38)
		var outward := _direction(turn)
		var length := lerpf(1.48, 0.32, pow(ratio, 0.84)) * rng.randf_range(0.77, 1.18)
		var root := Vector3.UP * height + lean * ratio
		var bend := root + outward * length * 0.55 + Vector3.DOWN * length * (0.17 - ratio * 0.13)
		var tip := root + outward * length + Vector3.UP * length * (-0.07 + ratio * 0.19)
		_taper(mesh, root, bend, length * 0.040, length * 0.021, BARK.darkened(0.15), 5)
		_taper(mesh, bend, tip, length * 0.021, 0.008, BARK.darkened(0.12), 4)
		var tint := NEEDLES.lerp(Color("#739078"), rng.randf_range(0.0, 0.45))
		for pair in range(3):
			var along := 0.30 + pair * 0.21
			var start := root.lerp(tip, along) - Vector3.UP * length * 0.08
			for side: float in [-1.0, 1.0]:
				var direction := _direction(turn + side * rng.randf_range(0.36, 0.88))
				var end := start + direction * length * (0.39 - pair * 0.055) + Vector3.UP * length * rng.randf_range(-0.09, 0.19)
				_spray(mesh, start, end, length * (0.185 - pair * 0.026), tint, rng)
		_spray(mesh, bend, tip + outward * 0.15, length * 0.25, tint.lightened(0.06), rng)
	_spray(mesh, fork - Vector3.UP * 0.65, fork + Vector3.UP * 0.28 + Vector3(0.13, 0, 0.02), 0.24, NEEDLES.lightened(0.13), rng)
	mesh.generate_normals()
	return mesh.commit()


static func aspen(seed_value: int) -> ArrayMesh:
	var rng := RandomNumberGenerator.new()
	rng.seed = seed_value
	var mesh := _surface()
	var lean := Vector3(rng.randf_range(-0.35, 0.27), 0, rng.randf_range(-0.23, 0.28))
	var trunk := Vector3.UP * 2.81 + lean
	_taper(mesh, Vector3.DOWN * 0.13, Vector3.UP * 0.40, 0.20, 0.127, PALE_BARK.darkened(0.08), 8)
	_taper(mesh, Vector3.UP * 0.40, trunk, 0.127, 0.052, PALE_BARK, 8)
	_taper(mesh, trunk, Vector3.UP * 4.65 + lean * 1.5, 0.052, 0.013, PALE_BARK, 6)
	for fork in range(8):
		var angle := fork * 2.39996 + rng.randf_range(-0.25, 0.25)
		var length := rng.randf_range(0.77, 1.34)
		var direction := _direction(angle)
		var start := Vector3.UP * (1.72 + fork * 0.27) + lean * 0.52
		var join := start + direction * length * 0.58 + Vector3.UP * (0.46 + rng.randf() * 0.14)
		var end := start + direction * length + Vector3.UP * (0.95 - fork * 0.032)
		_taper(mesh, start, join, 0.063 - fork * 0.0044, 0.026, PALE_BARK, 6)
		_taper(mesh, join, end, 0.027, 0.008, PALE_BARK, 5)
		var contrast := LEAVES.lerp(Color("#b4a265"), rng.randf_range(0.12, 0.72))
		var crown := end + Vector3.UP * 0.27
		_leaf_mass(mesh, crown, Vector3(0.55, 0.57, 0.56) * rng.randf_range(0.89, 1.14), contrast.darkened(0.08), rng)
		_leaf_mass(mesh, join.lerp(end, 0.62) + _direction(angle + 1.2) * 0.32 + Vector3.UP * 0.22, Vector3(0.47, 0.48, 0.46), contrast.lightened(0.03), rng)
		for spray in range(4):
			var turn := angle + spray * 2.4
			var offset := _direction(turn) * (0.44 + 0.09 * cos(turn * 5.0)) + Vector3.UP * rng.randf_range(-0.15, 0.45)
			var size := rng.randf_range(0.20, 0.34)
			_leaf_mass(mesh, crown + offset, Vector3(size, size * 0.9, size * 1.13), contrast.lerp(Color("#a2a563"), rng.randf_range(0.06, 0.24)), rng)
	mesh.generate_normals()
	return mesh.commit()


static func _surface() -> SurfaceTool:
	var mesh := SurfaceTool.new()
	mesh.begin(Mesh.PRIMITIVE_TRIANGLES)
	mesh.set_smooth_group(0)
	return mesh


static func _direction(angle: float) -> Vector3:
	return Vector3(cos(angle), 0, sin(angle))


static func _taper(mesh: SurfaceTool, start: Vector3, finish: Vector3, base: float, top: float, color: Color, sides: int) -> void:
	var direction := (finish - start).normalized()
	var basis := Basis(Quaternion(Vector3.UP, direction))
	for side in range(sides):
		var a := basis * _direction(side * TAU / sides)
		var b := basis * _direction((side + 1) * TAU / sides)
		var tone_a := color.darkened(0.28 * (0.5 + 0.5 * sin(side * 8.6)))
		var tone_b := color.darkened(0.28 * (0.5 + 0.5 * sin(((side + 1) % sides) * 8.6)))
		_point(mesh, start + a * base, tone_a)
		_point(mesh, start + b * base, tone_b)
		_point(mesh, finish + a * top, tone_a)
		_point(mesh, start + b * base, tone_b)
		_point(mesh, finish + b * top, tone_b)
		_point(mesh, finish + a * top, tone_a)


static func _spray(mesh: SurfaceTool, start: Vector3, finish: Vector3, width: float, tone: Color, rng: RandomNumberGenerator) -> void:
	var side := (finish - start).cross(Vector3.UP).normalized()
	# A dark branchlet runs through irregular pairs of narrow needle fans.
	var previous := start
	for index in range(1, 8):
		var ratio := float(index) / 8.0
		var point := start.lerp(finish, ratio) + Vector3.UP * sin(ratio * PI) * width * 0.21
		var reach := width * (0.45 + sin(ratio * PI) * 0.72)
		var ahead := (finish - start).normalized()
		for sign_value: float in [-1, 1]:
			var edge := side * sign_value
			for needle in range(2):
				var root := point + ahead * reach * 0.18 * needle
				var end := root + edge * reach * rng.randf_range(0.78, 1.29) + ahead * reach * rng.randf_range(0.80, 1.66)
				end.y += reach * rng.randf_range(-0.47, 0.25)
				var tint := tone.lightened(rng.randf_range(-0.13, 0.12))
				_point(mesh, root - ahead * reach * 0.25, tone.darkened(0.32), true)
				_point(mesh, root + ahead * reach * 0.14 + Vector3.UP * reach * 0.21, tint, true)
				_point(mesh, end, tint.darkened(0.06), true)
		var spine := side * width * 0.30
		_point(mesh, previous, tone.darkened(0.24), true)
		_point(mesh, point + spine, tone, true)
		_point(mesh, point - spine, tone.darkened(0.15), true)
		previous = point
	_point(mesh, previous - side * width * 0.18, tone, true)
	_point(mesh, previous + side * width * 0.18, tone, true)
	_point(mesh, finish, tone.lightened(0.12), true)


static func _leaf_mass(mesh: SurfaceTool, center: Vector3, size: Vector3, tone: Color, rng: RandomNumberGenerator) -> void:
	const SIDES := 8
	var rings: Array[Vector3] = []
	for row in range(1, 5):
		var latitude := -PI / 2.0 + row * PI / 5.0
		for side in range(SIDES):
			var rim := _direction(side * TAU / SIDES + row * 0.23)
			var radius := cos(latitude) * rng.randf_range(0.75, 1.23)
			rim = rim * radius + Vector3.UP * (sin(latitude) + rng.randf_range(-0.08, 0.08))
			rings.append(center + rim * size)
	for side in range(SIDES):
		var next := (side + 1) % SIDES
		_point(mesh, center - Vector3.UP * size.y, tone.darkened(0.35), true)
		_point(mesh, rings[next], tone.darkened(0.22), true)
		_point(mesh, rings[side], tone.darkened(0.22), true)
		for row in range(3):
			var a := row * SIDES
			var color := tone.darkened(0.18 - row * 0.07)
			_point(mesh, rings[a + side], color, true)
			_point(mesh, rings[a + next], color.lightened(0.04), true)
			_point(mesh, rings[a + side + SIDES], color.lightened(0.16), true)
			_point(mesh, rings[a + next], color.lightened(0.04), true)
			_point(mesh, rings[a + next + SIDES], color.lightened(0.16), true)
			_point(mesh, rings[a + side + SIDES], color.lightened(0.16), true)
		_point(mesh, rings[3 * SIDES + side], tone.lightened(0.13), true)
		_point(mesh, rings[3 * SIDES + next], tone.lightened(0.13), true)
		_point(mesh, center + Vector3.UP * size.y, tone.lightened(0.22), true)


static func _point(mesh: SurfaceTool, position: Vector3, color: Color, foliage: bool = false) -> void:
	mesh.set_uv(Vector2(1.0 if foliage else 0.0, 0.0))
	mesh.set_color(color)
	mesh.add_vertex(position)
