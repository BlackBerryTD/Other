extends Node3D
const Shape := preload("res://art/geometry.gd")
const Craft := preload("res://art/crafted_mesh.gd")

var _rng := RandomNumberGenerator.new()
var _stone: Array[ShaderMaterial] = []
var _groups: Array[SurfaceTool] = []
var _bronze := Shape.material(Color("#78674c"), 0.56, 0.45)
var _rune := Shape.material(Color("#78a49a"), 0.61, 0.26)


func build() -> void:
	_rng.seed = 30613
	for tint: Color in [Color("#66695e"), Color("#828272"), Color("#747468"), Color("#5b625b"), Color("#8d826c")]:
		_stone.append(Shape.stone(tint, Vector2.ONE, 0.46, 0.73, 0.0))
		_groups.append(Craft.surface())
	_waystone()
	_watch()
	_arch()
	for index in range(_groups.size()):
		_groups[index].generate_normals()
		Shape.mesh(self, _groups[index].commit(), _stone[index], Vector3.ZERO)


func _waystone() -> void:
	var center := Vector3(-2.2, 0, -6.15)
	_stonework(center + Vector3.UP * 0.17, Vector3(2.42, 0.36, 1.84), 0.15)
	_stonework(center + Vector3.UP * 0.43, Vector3(1.37, 0.26, 1.48), 0.11)
	_stonework(center + Vector3.UP * 1.49, Vector3(0.91, 2.19, 1.17), 0.23, Vector3(-0.02, 0.16, -0.085))
	_stonework(center + Vector3(-0.11, 2.43, 0.02), Vector3(0.71, 0.35, 1.04), 0.13, Vector3(0.09, 0.16, -0.22))
	Shape.ring(self, center + Vector3(-0.04, 1.77, 0.62), 0.31, 0.039, _bronze, Vector3(PI / 2.0, 0, 0.12))
	Shape.ring(self, center + Vector3(-0.04, 1.77, 0.64), 0.18, 0.018, _rune, Vector3(PI / 2.0, 0, 0.12))
	for stroke in range(3):
		var h := 1.37 - stroke * 0.19
		Shape.rod(self, center + Vector3(-0.12, h, 0.59), center + Vector3(0.10 - stroke * 0.02, h + 0.05, 0.59), 0.018, _bronze)


func _watch() -> void:
	var corner := Vector3(14.98, 0, -4.31)
	for course in range(5):
		for index in range(9):
			if index == 5 or index == 6:
				continue
			var x := -2.62 + index * 0.61 + 0.27 * float(course % 2)
			if index > 6:
				x += 0.59
			if (index == 4 and course > 0) or (index > 1 and index < 6 and course > 1):
				continue
			if (course >= 3 and index % 4 != 0 and index != 8) or (course == 4 and index != 8):
				continue
			_stonework(corner + Vector3(x, course * 0.36 + 0.15, _rng.randf_range(-0.08, 0.08)),
				Vector3(_rng.randf_range(0.54, 0.66), _rng.randf_range(0.31, 0.36), _rng.randf_range(0.56, 0.74)),
				0.071, Vector3(0, _rng.randf_range(-0.11, 0.11), _rng.randf_range(-0.077, 0.077)))
	for course in range(3):
		for part in range(3 - course):
			_stonework(Vector3(17.70, 0.14 + course * 0.29, -3.32 + part * 0.58), Vector3(0.69, 0.27, 0.54), 0.068)
	# The last two stubs still frame the roadward side of the watch.
	_stonework(corner + Vector3(2.91, 1.84, 0.025), Vector3(0.61, 0.34, 0.65), 0.11, Vector3(0, 0.09, -0.13))
	for fragment in range(25):
		var x := _rng.randf_range(-2.62, 2.95)
		var z := _rng.randf_range(0.39, 1.27)
		var size := _rng.randf_range(0.13, 0.51)
		_stonework(corner + Vector3(x, 0.11, z), Vector3(size, size * 0.61, size * 0.73), size * 0.22,
			Vector3(_rng.randf_range(-0.25, 0.19), _rng.randf_range(-PI, PI), 0.17))


func _arch() -> void:
	var center := Vector3(23, 0, -3.2)
	for side: float in [-1, 1]:
		var pier := center + Vector3(0, 0, side * 2.03)
		for step in range(2):
			_stonework(pier + Vector3.UP * (0.13 + step * 0.22), Vector3(2.15 - step * 0.29, 0.24, 1.37 - step * 0.23), 0.11)
		for course in range(6):
			var y := 0.57 + course * 0.40
			for half: float in [-1, 1]:
				var offset := 0.42 if course % 2 else 0.27
				var width := 1.80 * 0.5 + half * (offset - 0.35) * 2.0
				_stonework(pier + Vector3(half * (1.80 - width) * 0.5, y, side * _rng.randf_range(-0.05, 0.05)),
					Vector3(width - 0.03, 0.37, 1.06 + _rng.randf_range(-0.09, 0.09)), 0.082)
		_stonework(pier + Vector3.UP * 2.96, Vector3(1.99, 0.23, 1.19), 0.086)
		_stonework(pier + Vector3.UP * 3.13, Vector3(1.70, 0.17, 1.09), 0.067)
		var plaque := pier + Vector3(0.88, 1.60, 0)
		Shape.ring(self, plaque, 0.23, 0.029, _bronze, Vector3(0, 0, PI / 2.0))
		Shape.rod(self, plaque + Vector3.UP * 0.49, plaque - Vector3.UP * 0.48, 0.017, _bronze)
	for piece in range(13):
		var start := piece * PI / 13.0 + 0.009
		var finish := (piece + 1) * PI / 13.0 - 0.009
		_arch_block(center + Vector3.UP * 3.16, start, finish, 1.52, 2.53 if piece == 6 else 2.43, 0.88)
		_arch_block(center + Vector3.UP * 3.16, start, finish, 2.48, 2.60, 0.94)
	Shape.ring(self, center + Vector3(0.97, 5.34, 0), 0.17, 0.037, _bronze, Vector3(0, 0, PI / 2.0))


func _arch_block(origin: Vector3, from: float, to: float, inner: float, outer: float, depth: float) -> void:
	var group := _groups[_rng.randi_range(0, _groups.size() - 1)]
	var corners: Array[Vector3] = []
	for x: float in [-depth, depth]:
		for angle: float in [from, to]:
			for radius: float in [inner, outer]:
				corners.append(origin + Vector3(x, sin(angle) * radius, cos(angle) * radius))
	Craft.quad(group, corners[0], corners[2], corners[1], corners[3])
	Craft.quad(group, corners[4], corners[5], corners[6], corners[7])
	Craft.quad(group, corners[0], corners[1], corners[4], corners[5])
	Craft.quad(group, corners[2], corners[6], corners[3], corners[7])
	Craft.quad(group, corners[0], corners[4], corners[2], corners[6])
	Craft.quad(group, corners[1], corners[3], corners[5], corners[7])


func _stonework(point: Vector3, size: Vector3, bevel: float, euler := Vector3.ZERO) -> void:
	var group := _groups[_rng.randi_range(0, _groups.size() - 1)]
	Craft.block(group, point, size, bevel, Basis.from_euler(euler), _rng)
