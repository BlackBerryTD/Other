extends NavigationRegion3D

const MAIN_TRAIL := [
	Vector3(-26, 0, 0), Vector3(-19, 0, 0), Vector3(-13, 0, 0.8), Vector3(-7, 0, 0),
	Vector3(0, 0, 1.3), Vector3(7, 0, 2.8), Vector3(14, 0, 0), Vector3(25.1, 0, -3.2)
]
const NORTH_TRAIL := [
	Vector3(-13, 0, 0.8), Vector3(-9, 0, -4.5), Vector3(-3, 0, -8.0), Vector3(5, 0, -9.0),
	Vector3(10, 0, -9.0), Vector3(16, 0, -7.0), Vector3(22.0, 0, -3.2)
]

const MILL_TRACK := [
	Vector3(-18, 0, 0.1), Vector3(-16, 0, 4.4), Vector3(-12.4, 0, 7.2), Vector3(-8.1, 0, 7.6),
	Vector3(-3.1, 0, 5.6), Vector3(1, 0, 1.55)
]
const CAMP_TRACK := [
	Vector3(5, 0, -9), Vector3(7.5, 0, -12.4), Vector3(10, 0, -15.0), Vector3(13.2, 0, -15.1),
	Vector3(15, 0, -12.0), Vector3(16, 0, -7.0)
]
const POOL := Vector2(12.5, 11.8)
const TRACKS := [MAIN_TRAIL, NORTH_TRAIL, MILL_TRACK, CAMP_TRACK]
const TRACK_WIDTHS := [1.32, 0.92, 0.77, 0.68]
const RESERVE := [
	Vector3(-2.2, 0, -6.1), Vector3(15.8, 0, -4.3), Vector3(23, 0, -3.2),
	Vector3(-12.8, 0, 10.1), Vector3(12, 0, -17.9)
]
const Patches := preload("res://art/basin_props.gd")

const Shape := preload("res://art/geometry.gd")
const TideShader := preload("res://art/tidal_water.gdshader")

var _rng := RandomNumberGenerator.new()
var _noise := FastNoiseLite.new()
var _earth := Shape.ground(Color("#233b34"), Color("#586953"))
var _basalt := Shape.stone(Color("#4b5355"), Vector2(1.0, 0.53), 0.38, 0.73, 0.26)
var _ruin := Shape.stone(Color("#77766b"), Vector2(0.84, 0.39), 0.42, 0.74, 0.83)
var _bark := Shape.stone(Color("#484038"), Vector2(0.19, 2.4), 0.3, 0.55, 0.12)
var _foliage := _needle_material()
var _rune := Shape.material(Color("#6da99b"), 0.48, 0.3)


func _ready() -> void:
	_rng.seed = 192307
	_noise.seed = 192307
	_noise.frequency = 0.089
	_build_land()
	for index in range(TRACKS.size()):
		_trail(TRACKS[index], TRACK_WIDTHS[index])

	var water := PlaneMesh.new()
	water.size = Vector2(92, 72)
	var tide := ShaderMaterial.new()
	tide.shader = TideShader
	tide.set_shader_parameter(&"deep_water", Color("#20363a"))
	tide.set_shader_parameter(&"crest", Color("#59706d"))
	tide.set_shader_parameter(&"shore", Vector2(26.0, 17.0))
	tide.set_shader_parameter(&"coast_foam", 0.0)
	Shape.mesh(self, water, tide, Vector3(0, -0.66, 0))
	var pool := PlaneMesh.new()
	pool.size = Vector2(10.0, 9.0)
	var pool_material := tide.duplicate() as ShaderMaterial
	pool_material.set_shader_parameter(&"deep_water", Color("#234746"))
	pool_material.set_shader_parameter(&"crest", Color("#568078"))
	Shape.mesh(self, pool, pool_material, Vector3(POOL.x, -0.18, POOL.y))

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

	_populate()
	var props := Patches.new()
	props.position = Vector3.ZERO
	add_child(props)
	props.build(self)


func _needle_material() -> StandardMaterial3D:
	var finish := Shape.material(Color.WHITE)
	finish.vertex_color_use_as_albedo = true
	finish.cull_mode = BaseMaterial3D.CULL_DISABLED
	return finish


func _box(dimensions: Vector3) -> BoxMesh:
	var mesh := BoxMesh.new()
	mesh.size = dimensions
	return mesh


func _block(point: Vector3, dimensions: Vector3, material: Material) -> StaticBody3D:
	var body := StaticBody3D.new()
	body.position = point
	body.collision_mask = 0
	var collider := CollisionShape3D.new()
	var shape := BoxShape3D.new()
	shape.size = dimensions
	collider.shape = shape
	body.add_child(collider)
	Shape.mesh(body, _box(dimensions), material, Vector3.ZERO)
	add_child(body)
	return body


func _build_land() -> void:
	var visible_land := SurfaceTool.new()
	visible_land.begin(Mesh.PRIMITIVE_TRIANGLES)
	var walkable := PackedVector3Array()
	var samples := PackedVector3Array()
	const ROW_WIDTH := 77
	for z in range(-27, 29):
		for x in range(-38, 39):
			samples.append(Vector3(x, height_at(x, z), z))
	for row in range(55):
		for column in range(ROW_WIDTH - 1):
			var index := row * ROW_WIDTH + column
			var nw := samples[index]
			var ne := samples[index + 1]
			var sw := samples[index + ROW_WIDTH]
			var se := samples[index + ROW_WIDTH + 1]
			_land_face(visible_land, walkable, nw, ne, sw)
			_land_face(visible_land, walkable, ne, se, sw)
	visible_land.index()
	visible_land.generate_normals()
	Shape.mesh(self, visible_land.commit(), _earth, Vector3.ZERO)
	var floor_surface := ConcavePolygonShape3D.new()
	floor_surface.set_faces(walkable)
	var collider := CollisionShape3D.new()
	collider.shape = floor_surface
	var floor_body := StaticBody3D.new()
	floor_body.name = &"BasinFloor"
	floor_body.collision_mask = 0
	floor_body.add_to_group(&"prototype_ground")
	floor_body.add_child(collider)
	add_child(floor_body)


func _land_face(surface: SurfaceTool, walkable: PackedVector3Array, a: Vector3, b: Vector3, c: Vector3) -> void:
	if maxf(a.y, maxf(b.y, c.y)) < -0.73:
		return
	for point: Vector3 in [a, b, c]:
		surface.add_vertex(point)
	if minf(a.y, minf(b.y, c.y)) >= -0.27:
		walkable.append_array(PackedVector3Array([a, b, c]))


func height_at(x: float, z: float) -> float:
	var point := Vector2(x, z)
	var noise := _noise.get_noise_2d(x, z)
	var coast := 1.0 - pow(absf(x / 36.0), 6.0) - pow(absf(z / 25.0), 4.0) + noise * 0.15
	var dry_land := smoothstep(-0.02, 0.24, coast)
	var away := minf(_track_distance(point), _landmark_distance(point))
	var rise := smoothstep(1.4, 6.8, away)
	var hills := (noise * 1.52 + 0.70 + sin(z * 0.23 + x * 0.13) * 0.42) * rise
	var tarn := 1.0 - smoothstep(0.65, 1.0, ((point - POOL) / Vector2(4.5, 3.8)).length() + noise * 0.18)
	return lerpf(-1.16, hills - 1.42 * tarn, dry_land)


func _track_distance(point: Vector2) -> float:
	var nearest := INF
	var sample := Vector3(point.x, 0, point.y)
	for trail: Array in TRACKS:
		for index in range(trail.size() - 1):
			var closest := Geometry3D.get_closest_point_to_segment(sample, trail[index], trail[index + 1])
			nearest = minf(nearest, closest.distance_to(sample))
	return nearest


func _landmark_distance(point: Vector2) -> float:
	var nearest := INF
	for marker: Vector3 in RESERVE:
		nearest = minf(nearest, point.distance_to(Vector2(marker.x, marker.z)))
	return nearest


func _trail(points: Array, half_width: float) -> void:
	var material := Shape.ground(Color("#484034"), Color("#827255"), true)
	var ribbon := SurfaceTool.new()
	ribbon.begin(Mesh.PRIMITIVE_TRIANGLES)
	var edges: Array[Vector3] = []
	for index in range(points.size() - 1):
		var a: Vector3 = points[index]
		var b: Vector3 = points[index + 1]
		var from: Vector3 = a - points[maxi(index - 1, 0)]
		var toward: Vector3 = points[mini(index + 2, points.size() - 1)] - b
		var forward := (b - a).normalized()
		var start := (from.normalized() + forward).normalized()
		var finish := (toward.normalized() + forward).normalized()
		var count := ceili(a.distance_to(b) * 2.8)
		for index_in_segment in range(count + (1 if index == points.size() - 2 else 0)):
			var ratio := float(index_in_segment) / count
			var center := a.lerp(b, ratio)
			var tangent := start.lerp(finish, ratio).normalized()
			var offset := tangent.cross(Vector3.UP) * half_width * (0.95 + 0.18 * _noise.get_noise_2d(center.x * 2.5, center.z * 2.5))
			for side: float in [1.0, -1.0]:
				var edge := center + offset * side
				edge.y = height_at(edge.x, edge.z) + 0.034
				edges.append(edge)
	for index in range(0, edges.size() - 2, 2):
		var across := [0.0, 1.0, 0.0, 1.0, 1.0, 0.0]
		var order := [index, index + 1, index + 2, index + 1, index + 3, index + 2]
		for vertex in range(6):
			ribbon.set_uv(Vector2(index, across[vertex]))
			ribbon.set_normal(Vector3.UP)
			ribbon.add_vertex(edges[order[vertex]])
	Shape.mesh(self, ribbon.commit(), material, Vector3.ZERO)


func _populate() -> void:
	var trunks: Array[Transform3D] = []
	var crowns: Array[Transform3D] = []
	var aspen_tops: Array[Transform3D] = []
	var aspen_trunks: Array[Transform3D] = []
	var bushes: Array[Transform3D] = []
	var stones: Array[Transform3D] = []
	var herbs: Array[Transform3D] = []
	var used_trees: Array[Vector2] = []
	for sample in range(1500):
		var point := Vector2(_rng.randf_range(-35.5, 35.5), _rng.randf_range(-24.6, 24.6))
		var tall := sample < 460
		var road := _track_distance(point)
		var landmark := _landmark_distance(point)
		if road < (2.05 if tall else 1.12) or landmark < (2.95 if tall else 1.58):
			continue
		var height := height_at(point.x, point.y)
		if height < -0.34 or (height < -0.15 and point.distance_to(POOL) < 5.2):
			continue
		var ground := Vector3(point.x, height, point.y)
		var patch := _noise.get_noise_2d(point.x * 1.70, point.y * 1.70)
		if tall:
			if patch < -0.26 or not _tree_clear(used_trees, point):
				continue
			used_trees.append(point)
			var size := _rng.randf_range(0.65, 1.38)
			var orientation := Basis(Vector3.UP, _rng.randf() * TAU).scaled(Vector3(size, size, size))
			var tree := Transform3D(orientation, ground)
			if point.y > 4.5 and patch > 0.14:
				aspen_tops.append(tree)
				aspen_trunks.append(tree.translated_local(Vector3.UP * 1.38))
			else:
				crowns.append(tree)
				trunks.append(tree.translated_local(Vector3.UP * 1.24))
			if height > -0.10:
				var body := StaticBody3D.new()
				body.position = ground
				body.collision_mask = 0
				var shape := CylinderShape3D.new()
				shape.radius = size * 0.18
				shape.height = size * 2.15
				var collider := CollisionShape3D.new()
				collider.position.y = size * 1.07
				collider.shape = shape
				body.add_child(collider)
				add_child(body)
			continue

		var size := _rng.randf_range(0.53, 1.31)
		var orientation := Basis(Vector3.UP, _rng.randf() * TAU)
		if patch < -0.14 or height < -0.16:
			stones.append(Transform3D(orientation.scaled(Vector3(size * 1.1, size * 0.57, size * 0.87)), ground))
		elif patch > 0.15 and road > 1.75:
			bushes.append(Transform3D(orientation.scaled(Vector3(size, size, size)), ground))
		else:
			herbs.append(Transform3D(orientation.scaled(Vector3(size, size, size)), ground))

	var wood := CylinderMesh.new()
	wood.top_radius = 0.05
	wood.bottom_radius = 0.24
	wood.height = 2.48
	wood.radial_segments = 8
	var aspen := wood.duplicate() as CylinderMesh
	aspen.height = 2.76
	aspen.bottom_radius = 0.15
	var rock := SphereMesh.new()
	rock.radius = 0.52
	rock.height = 0.83
	rock.radial_segments = 6
	rock.rings = 2
	_batch(wood, _bark, trunks)
	_batch(_fir(), _foliage, crowns)
	_batch(aspen, Shape.stone(Color("#98948a"), Vector2(0.25, 0.75), 0.28, 0.15, 0.20), aspen_trunks)
	_batch(Patches.aspen(), _foliage, aspen_tops)
	_batch(Patches.shrub(), _foliage, bushes)
	_batch(rock, _basalt, stones)
	_batch(Patches.undergrowth(), _foliage, herbs)


func _tree_clear(used: Array[Vector2], point: Vector2) -> bool:
	for other in used:
		if other.distance_squared_to(point) < 3.8:
			return false
	return true


func _batch(mesh: Mesh, material: Material, transforms: Array[Transform3D]) -> void:
	var group := MultiMesh.new()
	group.transform_format = MultiMesh.TRANSFORM_3D
	group.mesh = mesh
	group.instance_count = transforms.size()
	for index in range(transforms.size()):
		group.set_instance_transform(index, transforms[index])
	var instances := MultiMeshInstance3D.new()
	instances.multimesh = group
	instances.material_override = material
	add_child(instances)


func _fir() -> ArrayMesh:
	var crown := SurfaceTool.new()
	crown.begin(Mesh.PRIMITIVE_TRIANGLES)
	for tier in range(5):
		var y := 1.29 + tier * 0.57
		var spread := 1.18 - tier * 0.18
		var top := Vector3(0.07 * tier, y + 1.12, -0.025 * tier)
		var rim: Array[Vector3] = []
		for branch in range(16):
			var angle := float(branch) * TAU / 16.0 + tier * 0.25
			var radius := spread * (0.49 if branch % 2 else _rng.randf_range(0.90, 1.13))
			rim.append(Vector3(cos(angle) * radius, y + _rng.randf_range(-0.14, 0.16), sin(angle) * radius))
		for branch in range(rim.size()):
			var color := Color("#23362d").lerp(Color("#62765b"), _rng.randf_range(0.18, 0.70))
			crown.set_color(color.lightened(0.08))
			crown.add_vertex(top)
			crown.set_color(color)
			crown.add_vertex(rim[(branch + 1) % rim.size()])
			crown.set_color(color.darkened(0.14))
			crown.add_vertex(rim[branch])
	crown.generate_normals()
	return crown.commit()
