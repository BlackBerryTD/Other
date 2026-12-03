extends NavigationRegion3D

const Shape := preload("res://art/geometry.gd")
const Craft := preload("res://art/crafted_mesh.gd")

@export_enum("Fork", "Archive", "Guard", "Sanctum") var layout := 0

var _floor := Shape.stone(Color("#44434d"), Vector2(0.98, 0.79), 0.44, 0.25)
var _wall := Shape.stone(Color("#535461"), Vector2(0.91, 0.53), 0.36, 0.27)
var _metal := Shape.material(Color("#978061"), 0.51, 0.43)
var _dark := Shape.material(Color("#333744"), 0.75)
var _glass := Shape.material(Color("#81b7bb"), 0.33, 0.18)


func _ready() -> void:
	_glass.emission_enabled = true
	_glass.emission = Color("#62a5aa")
	_glass.emission_energy_multiplier = 0.78
	_solid(Vector3(0, -0.46, 0), Vector3(24, 0.92, 17), _floor).add_to_group(&"prototype_ground")
	# Low foreground walls keep the approach readable at isometric zoom.
	_solid(Vector3(0, 0.31, 8.19), Vector3(24, 0.62, 0.58), _wall)
	if layout == 0:
		_side(Vector3(0, 0, -8.13), 24, 0.0, -1.0, 4.1)
	else:
		_side(Vector3(0, 0, -8.13), 24, 0.0, -3.25 if layout == 2 or layout == 1 else 0.0, 4.1 if layout == 2 or layout == 1 else 0.0)
	_side(Vector3(11.62, 0, 0), 16.15, PI / 2.0, 0.0, 4.0 if layout != 3 and layout != 1 else 0.0)
	_side(Vector3(-11.62, 0, 0), 16.15, PI / 2.0, 0.0, 4.1, 0.66)
	for x: float in [-8.65, 8.65]:
		_brazier(Vector3(x, 0, -5.9))
	match layout:
		0:
			_fork()
		1:
			_archive()
		2:
			_guard()
		3:
			_sanctum()


func _side(center: Vector3, length: float, yaw: float, opening: float, width: float, height: float = 2.65) -> void:
	var basis := Basis(Vector3.UP, yaw)
	if width <= 0.0:
		_wall_section(center, Vector2(-length / 2.0, length / 2.0), basis, height)
		return
	_wall_section(center, Vector2(-length / 2.0, opening - width / 2.0), basis, height)
	_wall_section(center, Vector2(opening + width / 2.0, length / 2.0), basis, height)
	if height > 1.0:
		_arch(center + basis * Vector3(opening, 0, 0), basis, width * 0.5)


func _wall_section(center: Vector3, span: Vector2, basis: Basis, height: float) -> void:
	var length := span.y - span.x
	var point := center + basis * Vector3((span.x + span.y) * 0.5, height * 0.5, 0)
	var body := _solid(point, Vector3(length, height, 0.68), _wall)
	body.basis = basis
	Shape.box(body, Vector3(0, height * 0.5 + 0.05, 0), Vector3(length, 0.14, 0.83), _dark)


func _arch(position: Vector3, basis: Basis, half: float) -> void:
	var surface := Craft.surface()
	var rng := RandomNumberGenerator.new()
	rng.seed = 783
	for part in range(11):
		var angle := (part + 0.5) * PI / 11.0
		var point := Vector3(cos(angle) * half, 2.30 + sin(angle) * half * 0.55, 0)
		var orientation := basis * Basis(Vector3(0, 0, 1), angle - PI / 2.0)
		Craft.block(surface, position + basis * point, Vector3(0.57, 0.43, 0.86), 0.068, orientation, rng)
	surface.generate_normals()
	Shape.mesh(self, surface.commit(), _wall, Vector3.ZERO)


func _fork() -> void:
	_dial(Vector3(0, 0.024, -0.9), 3.38)
	for x: float in [-4.7, 4.7]:
		Shape.box(self, Vector3(x, 0.043, 0), Vector3(2.82, 0.038, 0.16), _metal)
	for x: float in [-5.7, 2.8]:
		_column(Vector3(x, 0, -5.58))


func _archive() -> void:
	for x: float in [-4.5, 0, 4.5]:
		_dial(Vector3(x, 0.024, -3.84), 1.12)
		_solid(Vector3(x, 0.44, -3.84), Vector3(0.98, 0.88, 0.94), _wall)
		Shape.cylinder(self, Vector3(x, 0.98, -3.84), 0.54, 0.46, 0.17, _metal, 8)
		Shape.ring(self, Vector3(x, 1.39, -3.84), 0.36, 0.052, _metal, Vector3(1.06, 0.1, 0))
		Shape.sphere(self, Vector3(x, 1.37, -3.84), Vector3(0.24, 0.24, 0.24), _glass)
	for x: float in [1.50, 7.25, 9.40]:
		var rack := _solid(Vector3(x, 0.86, -7.46), Vector3(1.51, 1.73, 0.70), _dark)
		for y: float in [-0.36, 0.24]:
			Shape.box(rack, Vector3(0, y, 0.32), Vector3(1.61, 0.084, 0.74), _metal)
			for index in range(5):
				var color := Color("#725342").lerp(Color("#797d67"), index / 5.0)
				var slate := Shape.box(rack, Vector3(-0.49 + index * 0.22, y + 0.23, 0.64), Vector3(0.17, 0.34 + 0.042 * (index % 2), 0.22), Shape.material(color))
				slate.rotation.z = 0.09 if index == 3 else 0.0


func _guard() -> void:
	_dial(Vector3(4.5, 0.024, 0), 2.70)
	for point: Vector3 in [Vector3(-1.5, 0, -2.94), Vector3(1.5, 0, 2.94)]:
		_column(point)
	for z: float in [-3.6, 3.6]:
		_brazier(Vector3(8.43, 0, z))


func _sanctum() -> void:
	_dial(Vector3(3.55, 0.024, 0), 3.32)
	var point := Vector3(3.55, 0, 0)
	_solid(point + Vector3.UP * 0.28, Vector3(2.64, 0.56, 1.95), _wall)
	Shape.cylinder(self, point + Vector3.UP * 0.80, 0.77, 0.91, 0.77, _wall, 8)
	Shape.ring(self, point + Vector3.UP * 1.42, 0.85, 0.091, _metal, Vector3(PI / 2.0, 0, 0))
	Shape.ring(self, point + Vector3.UP * 1.42, 0.78, 0.067, _metal, Vector3(0.54, 0, 1.13))
	var lens := Shape.sphere(self, point + Vector3.UP * 1.51, Vector3(0.79, 0.74, 0.27), _glass)
	lens.rotate_y(0.25)
	for z: float in [-3.55, 3.55]:
		_column(Vector3(7.5, 0, z))
		_brazier(Vector3(5.58, 0, z))


func _dial(position: Vector3, radius: float) -> void:
	Shape.ring(self, position, radius, 0.065, _metal)
	Shape.ring(self, position + Vector3.UP * 0.004, radius * 0.85, 0.027, _metal)
	for index in range(16):
		var angle := index * TAU / 16.0
		var out := Vector3(cos(angle), 0, sin(angle))
		Shape.box(self, position + out * radius * 0.93, Vector3(0.30 if index % 4 == 0 else 0.12, 0.025, 0.045), _metal).rotation.y = -angle


func _column(point: Vector3) -> void:
	_solid(point + Vector3.UP * 0.21, Vector3(1.15, 0.42, 1.15), _wall)
	_solid(point + Vector3.UP * 1.28, Vector3(0.81, 1.96, 0.81), _wall)
	Shape.box(self, point + Vector3.UP * 2.23, Vector3(1.12, 0.18, 1.12), _metal)


func _brazier(point: Vector3) -> void:
	Shape.cylinder(self, point + Vector3.UP * 0.39, 0.24, 0.41, 0.79, _wall, 8)
	Shape.cylinder(self, point + Vector3.UP * 0.82, 0.44, 0.24, 0.27, _metal, 8)
	Shape.sphere(self, point + Vector3.UP * 1.02, Vector3(0.29, 0.37, 0.27), _glass)
	var lamp := OmniLight3D.new()
	lamp.position = point + Vector3.UP * 1.27
	lamp.light_color = Color("#7db5d4")
	lamp.light_energy = 2.25
	lamp.omni_range = 5.4
	add_child(lamp)


func _solid(position: Vector3, size: Vector3, material: Material) -> StaticBody3D:
	var body := StaticBody3D.new()
	body.position = position
	body.collision_mask = 0
	var collider := CollisionShape3D.new()
	var shape := BoxShape3D.new()
	shape.size = size
	collider.shape = shape
	body.add_child(collider)
	Shape.box(body, Vector3.ZERO, size, material)
	add_child(body)
	return body
