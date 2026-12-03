extends Node3D

const Shape := preload("res://art/geometry.gd")
const Wood := preload("res://art/saltwood.gdshader")

var _stone := Shape.stone(Color("#6d6c60"), Vector2(0.82, 0.39), 0.42, 0.68)
var _roof := Shape.stone(Color("#53554c"), Vector2(0.42, 0.51), 0.38, 0.16)
var _wood := ShaderMaterial.new()
var _beam := Shape.material(Color("#4d3e2f"))
var _bronze := Shape.material(Color("#66523d"), 0.49, 0.43)
var _canvas := Shape.material(Color("#8f8067"))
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
		var x := side * 1.91
		# Reverse winding on the opposite wall.
		gables.add_vertex(Vector3(x, 2.16, z))
		gables.add_vertex(Vector3(x, 3.16, 0))
		gables.add_vertex(Vector3(x, 2.16, -z))
	gables.generate_normals()
	Shape.mesh(parent, gables.commit(), _wood, Vector3.ZERO)
	Shape.box(parent, Vector3(0, 3.25, 0), Vector3(4.54, 0.14, 0.24), _beam)
	Shape.box(parent, Vector3(-1.43, 2.72, -0.72), Vector3(0.48, 1.54, 0.53), _stone)
	Shape.box(parent, Vector3(-1.43, 3.52, -0.72), Vector3(0.62, 0.14, 0.67), _stone)
	Shape.box(parent, Vector3(-0.52, 1.04, -1.30), Vector3(0.84, 1.70, 0.12), _beam)
	Shape.box(parent, Vector3(-0.52, 0.23, -1.52), Vector3(1.17, 0.25, 0.44), _stone)
	Shape.box(parent, Vector3(0.95, 1.40, -1.29), Vector3(0.62, 0.57, 0.105), _beam)
	Shape.box(parent, Vector3(0.95, 1.40, -1.36), Vector3(0.51, 0.44, 0.04), _flame)
	Shape.box(parent, Vector3(0.95, 1.40, -1.39), Vector3(0.057, 0.49, 0.053), _beam)
	Shape.box(parent, Vector3(0.95, 1.40, -1.39), Vector3(0.49, 0.057, 0.053), _beam)
	_lamp(parent, Vector3(0.01, 1.92, -1.49))
	for side: float in [-1.0, 1.0]:
		for segment in range(4):
			var post := Vector3(side * (2.47 + segment * 0.73), 0, -0.76 + segment * 0.12)
			Shape.cylinder(parent, post + Vector3.UP * 0.43, 0.065, 0.085, 0.86, _beam, 7)
			if segment < 3:
				Shape.rod(parent, post + Vector3.UP * 0.43, post + Vector3(side * 0.73, 0.46, 0.12), 0.042, _beam)


func _camp(parent: Node3D) -> void:
	parent.rotation.y = 0.30
	var shelter := Node3D.new()
	shelter.position = Vector3(1.49, 0.10, -0.89)
	parent.add_child(shelter)
	_collision(shelter, Vector3(0, 0.44, 0), Vector3(1.83, 0.91, 1.52))
	for side: float in [-1.0, 1.0]:
		var sheet := Shape.box(shelter, Vector3(side * 0.47, 0.66, 0), Vector3(1.36, 0.052, 1.77), _canvas)
		sheet.rotation.z = side * -0.87
		for z: float in [-0.88, 0.88]:
			Shape.rod(shelter, Vector3(side, 0.10, z), Vector3(0, 1.18, z), 0.037, _beam)
	Shape.rod(shelter, Vector3(0, 1.16, -0.95), Vector3(0, 1.16, 0.95), 0.045, _beam)
	var hearth := Vector3(-0.51, 0.15, 0.11)
	for index in range(9):
		var angle := index * TAU / 9.0
		Shape.sphere(parent, hearth + Vector3(cos(angle) * 0.48, 0, sin(angle) * 0.48), Vector3(0.34, 0.26, 0.32), _stone)
	for angle: float in [0.18, 1.28, 2.36]:
		var log := Shape.cylinder(parent, hearth, 0.062, 0.088, 0.72, _beam, 7)
		log.rotation = Vector3(PI / 2.0, angle, 0)
	Shape.cylinder(parent, hearth + Vector3.UP * 0.23, 0.023, 0.16, 0.36, _flame, 6).rotation.z = 0.21
	_light(parent, hearth + Vector3.UP * 0.38, 2.4, 4.3)
	for x: float in [-1.8, -2.57]:
		Shape.box(parent, Vector3(x, 0.22, -0.67), Vector3(0.62, 0.61, 0.64), _wood)


func _guidepost(parent: Node3D) -> void:
	Shape.cylinder(parent, Vector3.UP * 0.76, 0.067, 0.12, 1.52, _beam, 7)
	Shape.box(parent, Vector3(0.14, 1.29, 0), Vector3(0.74, 0.19, 0.08), _wood).rotation.y = 0.18
	Shape.cylinder(parent, Vector3(0.50, 1.29, -0.07), 0.008, 0.105, 0.24, _beam, 3).rotation.z = -PI / 2.0


func _lamp(parent: Node3D, point: Vector3) -> void:
	Shape.cylinder(parent, point, 0.102, 0.076, 0.19, _flame, 6)
	Shape.cylinder(parent, point + Vector3.UP * 0.14, 0.027, 0.15, 0.105, _bronze, 6)
	Shape.cylinder(parent, point + Vector3.DOWN * 0.13, 0.113, 0.060, 0.074, _bronze, 6)
	_light(parent, point + Vector3(0, 0, -0.10), 1.95, 4.2)


func _light(parent: Node3D, point: Vector3, energy: float, distance: float) -> void:
	var light := OmniLight3D.new()
	light.position = point
	light.light_color = Color("#ffc18c")
	light.light_energy = energy
	light.omni_range = distance
	parent.add_child(light)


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


static func aspen() -> ArrayMesh:
	var foliage := SurfaceTool.new()
	foliage.begin(Mesh.PRIMITIVE_TRIANGLES)
	for cluster in range(8):
		var angle := cluster * 2.40
		var distance := 0.23 + (cluster % 3) * 0.23
		var center := Vector3(cos(angle) * distance, 2.85 + (cluster % 4) * 0.29, sin(angle) * distance)
		for segment in range(7):
			var a := segment * TAU / 7.0 + angle
			var b := (segment + 1) * TAU / 7.0 + angle
			var ring := Vector3(cos(a) * 0.64, sin(a * 2.0) * 0.16, sin(a) * 0.64)
			var next := Vector3(cos(b) * 0.64, sin(b * 2.0) * 0.16, sin(b) * 0.64)
			var canopy := Color("#6f884f").lerp(Color("#b89659"), float((cluster + segment) % 4) * 0.17)
			_triangle(foliage, [center + Vector3.UP * 0.93, center + next, center + ring], [canopy.lightened(0.12), canopy, canopy])
			_triangle(foliage, [center + Vector3.DOWN * 0.46, center + ring, center + next], [canopy.darkened(0.37), canopy, canopy])
	foliage.generate_normals()
	return foliage.commit()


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
