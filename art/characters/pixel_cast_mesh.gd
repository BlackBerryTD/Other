extends RefCounted

const Data := preload("res://art/characters/pixel_cast_data.gd")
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


static func model(name: StringName) -> Dictionary:
	if _models.has(name):
		return _models[name]
	var record: Dictionary = Data.MODELS[name]
	var palette: Array[Color] = []
	for color_code: String in record.palette:
		palette.append(Color("#" + color_code))
	var material := StandardMaterial3D.new()
	material.vertex_color_use_as_albedo = true
	material.vertex_color_is_srgb = true
	material.roughness = 0.86
	var parts := {}
	for part: StringName in record.parts:
		var encoded: Array = record.parts[part]
		var voxels := _decode(encoded)
		parts[part] = _surface(voxels, palette, material)
	_models[name] = parts
	return parts


static func _decode(encoded: Array) -> Dictionary[Vector3i, int]:
	var bytes := Marshalls.base64_to_raw(encoded[1]).decompress(encoded[0], FileAccess.COMPRESSION_DEFLATE)
	var voxels: Dictionary[Vector3i, int] = {}
	assert(bytes.size() == encoded[0] and bytes.size() % 4 == 0)
	for index in range(0, bytes.size(), 4):
		var point := Vector3i(bytes[index] - 64, bytes[index + 1] - 64, bytes[index + 2] - 64)
		voxels[point] = bytes[index + 3]
	return voxels


static func _surface(voxels: Dictionary[Vector3i, int], palette: Array[Color], material: Material) -> ArrayMesh:
	var builder := SurfaceTool.new()
	builder.begin(Mesh.PRIMITIVE_TRIANGLES)
	builder.set_material(material)
	for point: Vector3i in voxels:
		var grain := posmod(point.x * 131 + point.y * 193 + point.z * 227, 29)
		var texture := 0.88 if grain in [2, 4, 13] else (1.08 if grain in [9, 17] else 1.0)
		var color := palette[voxels[point]]
		for face: Array in FACES:
			if voxels.has(point + face[0]):
				continue
			var strength: float = texture * face[2]
			builder.set_color(Color(minf(1, color.r * strength), minf(1, color.g * strength), minf(1, color.b * strength)))
			builder.set_normal(_axis(face[0]))
			for index: int in TRIANGLES:
				builder.add_vertex(_axis(point + face[1][index]) * UNIT)
	builder.index()
	return builder.commit()


static func _axis(point: Vector3i) -> Vector3:
	return Vector3(point.x, point.z, -point.y)
