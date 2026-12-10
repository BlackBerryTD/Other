extends RefCounted

const Cloth := preload("res://art/characters/woven_cloth.gdshader")
const Data := preload("res://art/characters/pixel_cast_data.gd")
const VariantData := {
	&"Human": preload("res://art/characters/creator/human.gd"),
	&"Elf": preload("res://art/characters/creator/elf.gd"),
	&"Dwarf": preload("res://art/characters/creator/dwarf.gd"),
	&"Half_Orc": preload("res://art/characters/creator/half_orc.gd"),
	&"Veilborn": preload("res://art/characters/creator/veilborn.gd"),
}
const UNIT := 0.043
# Vertex order is flipped when mapping the Blender file into Godot's clockwise faces.
const FACES := [
	[Vector3i(-1, 0, 0), [Vector3i(0, 0, 0), Vector3i(0, 0, 1), Vector3i(0, 1, 1), Vector3i(0, 1, 0)], 0.76],
	[Vector3i(1, 0, 0), [Vector3i(1, 0, 0), Vector3i(1, 1, 0), Vector3i(1, 1, 1), Vector3i(1, 0, 1)], 0.94],
	[Vector3i(0, -1, 0), [Vector3i(0, 0, 0), Vector3i(1, 0, 0), Vector3i(1, 0, 1), Vector3i(0, 0, 1)], 0.78],
	[Vector3i(0, 1, 0), [Vector3i(0, 1, 0), Vector3i(0, 1, 1), Vector3i(1, 1, 1), Vector3i(1, 1, 0)], 1.0],
	[Vector3i(0, 0, -1), [Vector3i(0, 0, 0), Vector3i(0, 1, 0), Vector3i(1, 1, 0), Vector3i(1, 0, 0)], 0.67],
	[Vector3i(0, 0, 1), [Vector3i(0, 0, 1), Vector3i(1, 0, 1), Vector3i(1, 1, 1), Vector3i(0, 1, 1)], 1.06],
]
const TRIANGLES := [0, 2, 1, 0, 3, 2]

static var _models: Dictionary[StringName, Dictionary] = {}


static func model(name: StringName, race: StringName = &"") -> Dictionary:
	var key := StringName(String(race) + "/" + String(name))
	if _models.has(key):
		return _models[key]
	var record: Dictionary = Data.MODELS[name] if race.is_empty() else VariantData[race].MODELS[name]
	var palette: Array[Color] = []
	for color_code: String in record.palette:
		palette.append(Color("#" + color_code))
	var material := StandardMaterial3D.new()
	material.vertex_color_use_as_albedo = true
	material.vertex_color_is_srgb = true
	material.roughness = 0.86
	var cloth := ShaderMaterial.new()
	cloth.shader = Cloth
	var parts := {}
	for part: StringName in record.parts:
		var encoded: Array = record.parts[part]
		var voxels := _decode(encoded)
		var rounding := 1.0
		match part:
			&"weapon", &"sheath": rounding = 0.56
			&"cape": rounding = 0.84
		parts[part] = _surface(voxels, palette, cloth if part == &"cape" else material, rounding)
	_models[key] = parts
	return parts


static func character_rig(race: StringName, role: StringName) -> Vector3i:
	return VariantData[race].MODELS[role].rig


static func _decode(encoded: Array) -> Dictionary[Vector3i, int]:
	var bytes := Marshalls.base64_to_raw(encoded[1]).decompress(encoded[0], FileAccess.COMPRESSION_DEFLATE)
	var voxels: Dictionary[Vector3i, int] = {}
	assert(bytes.size() == encoded[0] and bytes.size() % 4 == 0)
	for index in range(0, bytes.size(), 4):
		var point := Vector3i(bytes[index] - 64, bytes[index + 1] - 64, bytes[index + 2] - 64)
		voxels[point] = bytes[index + 3]
	return voxels


static func _surface(voxels: Dictionary[Vector3i, int], palette: Array[Color], material: Material, rounding: float) -> ArrayMesh:
	var positions: Dictionary[Vector3i, Vector3] = {}
	var normal_sums: Dictionary[Vector3i, Vector3] = {}
	var neighbors: Dictionary[Vector3i, Dictionary] = {}
	var quads: Array[Array] = []
	for point: Vector3i in voxels:
		var grain := posmod(point.x * 131 + point.y * 193 + point.z * 227, 29)
		var texture := 0.93 if grain in [2, 4, 13] else (1.055 if grain in [9, 17] else 1.0)
		for face: Array in FACES:
			if voxels.has(point + face[0]):
				continue
			var quad: Array[Vector3i] = []
			for corner: Vector3i in face[1]:
				quad.append(point + corner)
			var facing := _axis(face[0])
			for index in range(4):
				var vertex := quad[index]
				if not neighbors.has(vertex):
					neighbors[vertex] = {}
					positions[vertex] = _axis(vertex)
					normal_sums[vertex] = Vector3.ZERO
				var adjacent := neighbors[vertex]
				adjacent[quad[(index + 3) % 4]] = true
				adjacent[quad[(index + 1) % 4]] = true
				normal_sums[vertex] += facing
			var strength := texture * lerpf(1.0, face[2], 0.52)
			var color := palette[voxels[point]] * strength
			color = Color(minf(1, color.r), minf(1, color.g), minf(1, color.b))
			quads.append([quad, facing, color])

	# Match the Blender exports. Preserve sole height while rounding adjacent facets.
	for weight: float in [0.68, 0.35]:
		var rounded: Dictionary[Vector3i, Vector3] = {}
		for vertex: Vector3i in neighbors:
			var adjacent := neighbors[vertex]
			var center := Vector3.ZERO
			for neighbor: Vector3i in adjacent:
				center += positions[neighbor]
			var position := positions[vertex].lerp(center / adjacent.size(), weight * rounding)
			if vertex.z == 0:
				position.y = 0.0
			rounded[vertex] = position
		positions = rounded

	var builder := SurfaceTool.new()
	builder.begin(Mesh.PRIMITIVE_TRIANGLES)
	builder.set_material(material)
	for face in quads:
		var facing: Vector3 = face[1]
		builder.set_color(face[2])
		var corners: Array[Vector3] = []
		var normals: Array[Vector3] = []
		for vertex: Vector3i in face[0]:
			corners.append(positions[vertex])
			normals.append(facing.lerp(normal_sums[vertex].normalized(), 0.66 * rounding).normalized())
		var center := (corners[0] + corners[1] + corners[2] + corners[3]) * 0.25
		var center_normal := (normals[0] + normals[1] + normals[2] + normals[3]).normalized()
		for index in range(4):
			var next := (index + 1) % 4
			var previous := (index + 3) % 4
			var points := [
				corners[index], corners[index].lerp(corners[next], 0.5),
				center, corners[previous].lerp(corners[index], 0.5),
			]
			var directions := [
				normals[index], (normals[index] + normals[next]).normalized(),
				center_normal, (normals[previous] + normals[index]).normalized(),
			]
			for triangle_index: int in TRIANGLES:
				builder.set_normal(directions[triangle_index])
				builder.add_vertex(points[triangle_index] * UNIT)
	builder.index()
	return builder.commit()


static func _axis(point: Vector3i) -> Vector3:
	return Vector3(point.x, point.z, -point.y)
