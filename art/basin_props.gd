extends Node3D

const Shape := preload("res://art/geometry.gd")
const Wood := preload("res://art/saltwood.gdshader")
const Craft := preload("res://art/crafted_mesh.gd")

var _stone := Shape.stone(Color("#6d6c60"), Vector2(0.82, 0.39), 0.42, 0.68)
var _roof := Shape.material(Color("#343a39"))
var _shingle_colors: Array[Color] = [Color("#4f5652"), Color("#62645b"), Color("#575951"), Color("#777467")]
var _trim := Shape.material(Color("#60503d"))
var _rope := Shape.material(Color("#958767"))
var _leather := Shape.material(Color("#63493b"))
var _canvas_shadow := Shape.material(Color("#48392d"))
var _ash := Shape.material(Color("#292a25"))
var _fire_light: OmniLight3D
var _tongues: Array[MeshInstance3D] = []
var _fire_age := 0.0
var _wood := ShaderMaterial.new()
var _beam := Shape.material(Color("#4d3e2f"))
var _bronze := Shape.material(Color("#66523d"), 0.49, 0.43)
var _canvas := Shape.material(Color("#9f8061"))
var _flame := Shape.material(Color("#efad61"), 0.58)


func build(terrain: Node3D) -> void:
	_wood.shader = Wood
	_wood.set_shader_parameter(&"timber", Color("#67513a"))
	_flame.emission_enabled = true
	_flame.emission = Color("#ff9d4c")
	_flame.emission_energy_multiplier = 0.77
	var lodge := _grounded(terrain, -12.8, 10.1)
	_lodge(lodge)
	var camp := _grounded(terrain, 12, -17.9)
	_camp(camp)
	for point: Vector3 in [Vector3(-17, 0, 3.04), Vector3(-2, 0, 4.77), Vector3(7.05, 0, -11.15), Vector3(19.25, 0, -6.8)]:
		_guidepost(_grounded(terrain, point.x, point.z))
	for point: Vector3 in [Vector3(-6, 0, -12.8), Vector3(3.2, 0, 9.7), Vector3(24.4, 0, -8.2)]:
		var site := _grounded(terrain, point.x, point.z)
		Shape.box(site, Vector3(0, 0.16, 0), Vector3(1.2, 0.32, 0.89), _stone)
		Shape.box(site, Vector3(-0.15, 0.42, 0), Vector3(0.72, 0.22, 0.62), _stone).rotation.y = -0.26
		Shape.box(site, Vector3(0.02, 0.61, 0.04), Vector3(0.40, 0.19, 0.43), _stone).rotation.y = 0.28


func _lodge(parent: Node3D) -> void:
	parent.rotation.y = -0.93
	_collision(parent, Vector3(0, 1, 0), Vector3(4.0, 2.45, 2.65))
	Shape.box(parent, Vector3(0, 0.16, 0), Vector3(4.18, 0.51, 2.80), _stone)
	Shape.box(parent, Vector3(0, 1.17, 0), Vector3(3.87, 2.07, 2.55), _wood)
	for x: float in [-1.83, 1.83]:
		for z: float in [-1.20, 1.20]:
			Shape.box(parent, Vector3(x, 1.25, z), Vector3(0.29, 2.24, 0.29), _beam)
		Shape.rod(parent, Vector3(x, 2.23, -1.32), Vector3(x, 3.16, 0), 0.076, _beam)
		Shape.rod(parent, Vector3(x, 3.16, 0), Vector3(x, 2.23, 1.32), 0.076, _beam)
	var gables := SurfaceTool.new()
	gables.begin(Mesh.PRIMITIVE_TRIANGLES)
	for side: float in [-1.0, 1.0]:
		var z := side * 1.28
		var tiles := Shape.box(parent, Vector3(0, 2.67, side * 0.79), Vector3(4.45, 0.12, 1.89), _roof)
		tiles.rotation.x = side * 0.61
		_shingles(tiles)
		var x := side * 1.91
		gables.add_vertex(Vector3(x, 2.16, z))
		gables.add_vertex(Vector3(x, 3.16, 0))
		gables.add_vertex(Vector3(x, 2.16, -z))
	gables.generate_normals()
	Shape.mesh(parent, gables.commit(), _wood, Vector3.ZERO)
	Shape.cylinder(parent, Vector3(0, 3.25, 0), 0.104, 0.109, 4.57, _trim, 8).rotation.z = PI / 2.0
	for course in range(7):
		var y := 2.18 + course * 0.20
		Shape.box(parent, Vector3(-1.43, y, -0.72), Vector3(0.48 - 0.018 * (course % 2), 0.19, 0.55), _stone).rotation.y = -0.052 * (course % 3)
	Shape.box(parent, Vector3(-1.43, 3.58, -0.72), Vector3(0.62, 0.14, 0.67), _stone)
	Shape.box(parent, Vector3(-1.43, 3.66, -0.72), Vector3(0.27, 0.025, 0.32), _ash)
	_door(parent)
	_window(parent, Vector3(0.96, 1.42, -1.32), 0.0)
	_window(parent, Vector3(1.95, 1.51, 0.16), -PI / 2.0)
	_lamp(parent, Vector3(0.02, 1.96, -1.50))
	for side: float in [-1.0, 1.0]:
		var fascia := Vector3(side * 2.15, 2.23, 1.46)
		Shape.rod(parent, fascia, Vector3(side * 2.15, 3.25, 0), 0.061, _trim)
		Shape.rod(parent, Vector3(side * 2.15, 3.25, 0), Vector3(side * 2.15, 2.23, -1.46), 0.061, _trim)
		var join := Vector3(side * 1.74, 0.42, -1.33)
		Shape.rod(parent, join, Vector3(side * 1.19, 0.96, -1.33), 0.069, _beam)
		for segment in range(4):
			var post := Vector3(side * (2.47 + segment * 0.73), 0, -0.76 + segment * 0.12)
			Shape.cylinder(parent, post + Vector3.UP * 0.43, 0.065, 0.085, 0.86, _beam, 7)
			if segment < 3:
				Shape.rod(parent, post + Vector3.UP * 0.43, post + Vector3(side * 0.73, 0.46, 0.12), 0.042, _beam)
	_build_woodshed(parent)


func _shingles(roof: MeshInstance3D) -> void:
	var rng := RandomNumberGenerator.new()
	rng.seed = 932
	var groups: Array[SurfaceTool] = []
	for color in _shingle_colors:
		groups.append(Craft.surface())
	for row in range(7):
		for column in range(13):
			var x := clampf(-2.06 + column * 0.338 + (row % 2) * 0.139, -2.13, 2.13)
			var point := Vector3(x, 0.078 + row * 0.006, -0.83 + row * 0.257)
			var size := Vector3(0.313 + rng.randf_range(-0.027, 0.025), 0.041, 0.265 + rng.randf_range(-0.018, 0.012))
			var group := groups[rng.randi_range(0, groups.size() - 1)]
			Craft.block(group, point, size, 0.021, Basis(Vector3.UP, rng.randf_range(-0.041, 0.044)), rng)
	for index in range(groups.size()):
		groups[index].generate_normals()
		Shape.mesh(roof, groups[index].commit(), Shape.material(_shingle_colors[index]), Vector3.ZERO)


func _door(parent: Node3D) -> void:
	var threshold := Vector3(-0.57, 0, -1.34)
	Shape.box(parent, threshold + Vector3.UP * 1.14, Vector3(0.92, 1.89, 0.14), _beam)
	Shape.box(parent, threshold + Vector3(0, 1.10, -0.093), Vector3(0.74, 1.73, 0.073), _wood)
	for height: float in [0.63, 1.59]:
		Shape.box(parent, threshold + Vector3(-0.15, height, -0.15), Vector3(0.44, 0.071, 0.041), _bronze)
	Shape.ring(parent, threshold + Vector3(0.23, 1.05, -0.17), 0.098, 0.029, _bronze, Vector3(PI / 2.0, 0, 0))
	for step in range(2):
		Shape.box(parent, threshold + Vector3(0, 0.22 - step * 0.13, -0.26 - step * 0.21), Vector3(1.15 + step * 0.16, 0.24, 0.43), _stone)


func _window(parent: Node3D, at: Vector3, turn: float) -> void:
	var frame := Node3D.new()
	frame.position = at
	frame.rotation.y = turn
	parent.add_child(frame)
	Shape.box(frame, Vector3.ZERO, Vector3(0.68, 0.61, 0.11), _beam)
	Shape.box(frame, Vector3(0, 0, -0.071), Vector3(0.49, 0.44, 0.025), _flame)
	Shape.box(frame, Vector3(0, 0, -0.092), Vector3(0.042, 0.49, 0.046), _trim)
	Shape.box(frame, Vector3(0, 0, -0.092), Vector3(0.51, 0.046, 0.044), _trim)
	Shape.box(frame, Vector3(0, -0.30, -0.075), Vector3(0.76, 0.084, 0.24), _stone)
	for side: float in [-1, 1]:
		var shutter := Shape.box(frame, Vector3(side * 0.44, 0, -0.063), Vector3(0.26, 0.51, 0.059), _wood)
		shutter.rotation.y = side * 0.38


func _build_woodshed(parent: Node3D) -> void:
	var shed := Node3D.new()
	shed.position = Vector3(1.40, 0.02, 2.02)
	parent.add_child(shed)
	_collision(shed, Vector3(0, 0.52, 0.13), Vector3(1.47, 1.16, 1.17))
	for x: float in [-0.75, 0.75]:
		Shape.box(shed, Vector3(x, 0.65, 0.72), Vector3(0.13, 1.28, 0.13), _beam)
		Shape.rod(shed, Vector3(x, 0.96, 0.72), Vector3(x, 1.46, 0.20), 0.05, _trim)
	var roof := Shape.box(shed, Vector3(0, 1.43, 0.19), Vector3(1.84, 0.13, 1.69), _roof)
	roof.rotation.x = 0.27
	for course in range(3):
		for log in range(4):
			var wood := Shape.cylinder(shed, Vector3(-0.56 + log * 0.30 + 0.07 * (course % 2), 0.18 + course * 0.25, 0.24),
				0.113, 0.139, 0.82, _wood, 7)
			wood.rotation.x = PI / 2.0


func _camp(parent: Node3D) -> void:
	parent.rotation.y = 0.30
	var shelter := Node3D.new()
	shelter.position = Vector3(1.49, 0.015, -0.89)
	parent.add_child(shelter)
	_collision(shelter, Vector3(0, 0.44, 0), Vector3(1.83, 0.98, 1.54))
	_tent(shelter)
	var hearth := Vector3(-0.55, 0.09, 0.15)
	Shape.cylinder(parent, hearth, 0.41, 0.46, 0.055, _ash, 12)
	for index in range(11):
		var angle := index * TAU / 11.0
		var size := 0.24 + 0.059 * sin(index * 9.1)
		var stone := Shape.sphere(parent, hearth + Vector3(cos(angle) * 0.49, 0.025, sin(angle) * 0.49),
			Vector3(size * 1.28, size * 0.64, size), _stone)
		stone.rotation.y = angle
	for angle: float in [0.17, 1.28, 2.36]:
		var log := Shape.cylinder(parent, hearth + Vector3.UP * 0.09, 0.052, 0.074, 0.72, _ash, 7)
		log.rotation = Vector3(PI / 2.0, angle, 0)
	var ember := Shape.material(Color("#ad4b27"), 0.75)
	ember.emission_enabled = true
	ember.emission = Color("#d95822")
	ember.emission_energy_multiplier = 1.3
	for index in range(9):
		var a := index * 2.39996
		Shape.sphere(parent, hearth + Vector3(cos(a) * 0.22, 0.123, sin(a) * 0.22), Vector3(0.16, 0.056, 0.084), ember)
	for index in range(4):
		var angle := index * TAU / 4.0
		var base := hearth + Vector3(0.09 * cos(angle), 0.27, 0.09 * sin(angle))
		var flame := Shape.cylinder(parent, base, 0.005, 0.11 - index * 0.016, 0.35 - index * 0.037, _flame, 6)
		_tongues.append(flame)
	_fire_light = _light(parent, hearth + Vector3.UP * 0.36, 2.53, 4.6)
	var cook := hearth + Vector3(0.0, 0.03, -0.26)
	for direction: float in [-1.0, 1.0]:
		Shape.rod(parent, cook + Vector3(direction * 0.48, 0, -0.08), cook + Vector3(direction * 0.40, 0.79, 0.04), 0.034, _beam)
	Shape.rod(parent, cook + Vector3(-0.46, 0.79, 0.04), cook + Vector3(0.46, 0.79, 0.04), 0.031, _beam)
	Shape.rod(parent, cook + Vector3(0, 0.79, 0.04), cook + Vector3(0, 0.47, 0.04), 0.012, _bronze)
	Shape.cylinder(parent, cook + Vector3(0, 0.42, 0.04), 0.169, 0.112, 0.19, _bronze, 10)
	_supply_crate(parent, Vector3(-1.75, 0.05, -0.65))
	_supply_crate(parent, Vector3(-2.42, 0.04, -0.87))
	Shape.sphere(parent, Vector3(-1.96, 0.25, -0.13), Vector3(0.48, 0.45, 0.49), _canvas)
	Shape.box(parent, Vector3(-1.40, 0.11, 0.76), Vector3(0.74, 0.13, 0.43), _leather).rotation.y = 0.29


func _tent(parent: Node3D) -> void:
	var canvas := Craft.surface()
	_canvas.cull_mode = BaseMaterial3D.CULL_DISABLED
	_canvas_shadow.cull_mode = BaseMaterial3D.CULL_DISABLED
	for side: float in [-1.0, 1.0]:
		for bay in range(8):
			var a := -0.90 + bay * 0.22
			var b := a + 0.22
			for seam in range(4):
				var t := seam * 0.25
				Craft.quad(canvas, _tent_point(side, t, a), _tent_point(side, t, b),
					_tent_point(side, t + 0.25, a), _tent_point(side, t + 0.25, b))
		for z: float in [-0.89, 0.86]:
			var foot := _tent_point(side, 1.0, z)
			Shape.rod(parent, foot, _tent_point(side, 0.0, z), 0.026, _trim)
			var stake := Vector3(side * 1.24, 0.05, z * 1.19)
			Shape.rod(parent, stake - Vector3.UP * 0.07, stake + Vector3.UP * 0.14, 0.025, _beam)
			Shape.rod(parent, stake + Vector3.UP * 0.045, _tent_point(side, 0.73, z), 0.011, _rope)
		for stitch: float in [-0.48, 0.36]:
			for seam in range(4):
				Shape.rod(parent, _tent_point(side, seam * 0.25, stitch) + Vector3.UP * 0.009,
					_tent_point(side, (seam + 1) * 0.25, stitch) + Vector3.UP * 0.009, 0.008, _rope)
	canvas.generate_normals()
	Shape.mesh(parent, canvas.commit(), _canvas, Vector3.ZERO)
	var lining := Craft.surface()
	Craft.triangle(lining, Vector3(-1, 0.09, -0.87), Vector3(0, 1.29, -0.87), Vector3(1, 0.09, -0.87))
	lining.generate_normals()
	Shape.mesh(parent, lining.commit(), _canvas_shadow, Vector3.ZERO)
	Shape.rod(parent, Vector3(0, 1.29, -0.98), Vector3(0, 1.29, 0.99), 0.037, _beam)


func _tent_point(side: float, across: float, depth: float) -> Vector3:
	var arch := 1.29 - across * 1.20 - (1.0 - depth * depth) * sin(across * PI) * 0.115
	return Vector3(side * across * (0.96 + 0.055 * cos(depth * 7.0)), arch, depth)


func _supply_crate(parent: Node3D, point: Vector3) -> void:
	Shape.box(parent, point + Vector3.UP * 0.27, Vector3(0.58, 0.55, 0.60), _wood)
	for height: float in [0.085, 0.46]:
		Shape.box(parent, point + Vector3(0, height, 0.31), Vector3(0.62, 0.082, 0.048), _trim)
		Shape.box(parent, point + Vector3(-0.30, height, 0), Vector3(0.045, 0.082, 0.62), _trim)
	Shape.ring(parent, point + Vector3(0, 0.30, 0.32), 0.082, 0.023, _bronze, Vector3(PI / 2.0, 0, 0))


func _process(delta: float) -> void:
	if _fire_light == null:
		return
	_fire_age += delta
	_fire_light.light_energy = 2.48 + 0.18 * sin(_fire_age * 8.3) + 0.11 * sin(_fire_age * 13.7)
	for index in range(_tongues.size()):
		var pulse := _fire_age * (5.8 + index * 1.1) + index * 1.6
		_tongues[index].scale.y = 1.04 + 0.26 * sin(pulse)
		_tongues[index].rotation = Vector3(sin(pulse * 0.66) * 0.22, index * 0.74, cos(pulse * 0.82) * 0.25)


func _guidepost(parent: Node3D) -> void:
	Shape.cylinder(parent, Vector3.UP * 0.76, 0.067, 0.12, 1.52, _beam, 7)
	Shape.box(parent, Vector3(0.14, 1.29, 0), Vector3(0.74, 0.19, 0.08), _wood).rotation.y = 0.18
	Shape.cylinder(parent, Vector3(0.50, 1.29, -0.07), 0.008, 0.105, 0.24, _beam, 3).rotation.z = -PI / 2.0


func _lamp(parent: Node3D, point: Vector3) -> void:
	Shape.cylinder(parent, point, 0.102, 0.076, 0.19, _flame, 6)
	Shape.cylinder(parent, point + Vector3.UP * 0.14, 0.027, 0.15, 0.105, _bronze, 6)
	Shape.cylinder(parent, point + Vector3.DOWN * 0.13, 0.113, 0.060, 0.074, _bronze, 6)
	_light(parent, point + Vector3(0, 0, -0.10), 1.95, 4.2)


func _light(parent: Node3D, point: Vector3, energy: float, distance: float) -> OmniLight3D:
	var light := OmniLight3D.new()
	light.position = point
	light.light_color = Color("#ffc18c")
	light.light_energy = energy
	light.omni_range = distance
	parent.add_child(light)
	return light


func _grounded(terrain: Node3D, x: float, z: float) -> Node3D:
	var parent := Node3D.new()
	parent.position = Vector3(x, terrain.height_at(x, z), z)
	add_child(parent)
	return parent


func _collision(parent: Node3D, point: Vector3, dimensions: Vector3) -> void:
	var body := StaticBody3D.new()
	body.position = point
	body.collision_mask = 0
	var collider := CollisionShape3D.new()
	var shape := BoxShape3D.new()
	shape.size = dimensions
	collider.shape = shape
	body.add_child(collider)
	parent.add_child(body)


static func shrub() -> ArrayMesh:
	var surface := SurfaceTool.new()
	surface.begin(Mesh.PRIMITIVE_TRIANGLES)
	for cluster in range(6):
		var angle := cluster * TAU / 6.0
		var point := Vector3(cos(angle) * 0.36, 0.24 + 0.14 * sin(cluster * 4.0), sin(angle) * 0.36)
		for blade in range(7):
			var turn := angle + blade * TAU / 7.0
			var out := Vector3(cos(turn), 0, sin(turn))
			var tip := point + out * 0.43 - Vector3.UP * 0.055
			var ridge := point + out * 0.18 + Vector3.UP * 0.24
			var side := out.cross(Vector3.UP) * 0.17
			var dark := Color("#315547")
			var light := Color("#728b5b").lerp(Color("#9a7956"), float(cluster % 3) * 0.17)
			_triangle(surface, [point - side, ridge, tip], [dark, light, dark.lightened(0.12)])
			_triangle(surface, [ridge, point + side, tip], [light, dark, dark.lightened(0.12)])
	surface.generate_normals()
	return surface.commit()


static func undergrowth() -> ArrayMesh:
	var surface := SurfaceTool.new()
	surface.begin(Mesh.PRIMITIVE_TRIANGLES)
	for blade in range(11):
		var angle := blade * 2.40
		var direction := Vector3(cos(angle), 0, sin(angle))
		var root := direction * (0.11 + 0.08 * sin(blade * 9.0))
		var edge := direction.cross(Vector3.UP) * 0.026
		var tip := root + Vector3.UP * (0.49 + 0.15 * sin(blade * 6.1)) + direction * 0.34
		_triangle(surface, [root + edge, root - edge, tip], [Color("#445846"), Color("#354538"), Color("#8e9671")])
	surface.generate_normals()
	return surface.commit()


static func _triangle(surface: SurfaceTool, vertices: Array[Vector3], colors: Array[Color]) -> void:
	for index in range(3):
		surface.set_color(colors[index])
		surface.add_vertex(vertices[index])
