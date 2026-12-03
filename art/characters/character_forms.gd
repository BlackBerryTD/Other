extends RefCounted

const Shape := preload("res://art/geometry.gd")
const Gear := preload("res://art/characters/gear_finish.gdshader")


static func finish(color: String, aged_color: String, metal: float = 0.0, wear: float = 0.5, rough: float = 0.84) -> ShaderMaterial:
	var material := ShaderMaterial.new()
	material.shader = Gear
	material.set_shader_parameter(&"dye", Color(color))
	material.set_shader_parameter(&"aged", Color(aged_color))
	material.set_shader_parameter(&"metallic_amount", metal)
	material.set_shader_parameter(&"worn_look", wear)
	material.set_shader_parameter(&"rough", rough)
	return material


static func pivot(parent: Node3D, at: Vector3) -> Node3D:
	var node := Node3D.new()
	node.position = at
	parent.add_child(node)
	return node


# Each profile row specifies height, half-width, depth, then the spine offset.
static func loft(parent: Node3D, at: Vector3, tiers: Array[Vector4], material: Material, sides := 12) -> MeshInstance3D:
	var builder := surface()
	var rows: Array[Vector3] = []
	for tier in tiers:
		for side in range(sides):
			var angle := side * TAU / sides
			rows.append(Vector3(cos(angle) * tier.y, tier.x, sin(angle) * tier.z + tier.w))
	for tier in range(tiers.size() - 1):
		for side in range(sides):
			var index := tier * sides + side
			var next := tier * sides + (side + 1) % sides
			quad(builder, rows[index], rows[next], rows[index + sides], rows[next + sides])
	var last := (tiers.size() - 1) * sides
	for side in range(1, sides - 1):
		triangle(builder, rows[0], rows[side + 1], rows[side])
		triangle(builder, rows[last], rows[last + side], rows[last + side + 1])
	return attach(parent, builder, material, at)


# The raised face tapers toward the back plate, leaving bevels around its edge.
static func plate(parent: Node3D, at: Vector3, outline: PackedVector2Array, depth: float, material: Material) -> MeshInstance3D:
	var builder := surface(false)
	var center := Vector2.ZERO
	for point in outline:
		center += point
	center /= outline.size()
	for index in range(outline.size()):
		var a := outline[index]
		var b := outline[(index + 1) % outline.size()]
		var e1 := Vector3(a.x, a.y, 0)
		var e2 := Vector3(b.x, b.y, 0)
		var r1 := a.lerp(center, 0.22)
		var r2 := b.lerp(center, 0.22)
		var raised_a := Vector3(r1.x, r1.y, -depth * 0.72)
		var raised_b := Vector3(r2.x, r2.y, -depth * 0.72)
		quad(builder, raised_a, raised_b, e1, e2)
		triangle(builder, raised_a, Vector3(center.x, center.y, -depth), raised_b)
	return attach(parent, builder, material, at)


static func surface(smooth := true) -> SurfaceTool:
	var builder := SurfaceTool.new()
	builder.begin(Mesh.PRIMITIVE_TRIANGLES)
	builder.set_smooth_group(0 if smooth else -1)
	return builder


static func triangle(builder: SurfaceTool, a: Vector3, b: Vector3, c: Vector3) -> void:
	builder.add_vertex(a)
	builder.add_vertex(b)
	builder.add_vertex(c)


static func quad(builder: SurfaceTool, a: Vector3, b: Vector3, c: Vector3, d: Vector3) -> void:
	triangle(builder, a, b, c)
	triangle(builder, b, d, c)


static func attach(parent: Node3D, builder: SurfaceTool, material: Material, at := Vector3.ZERO) -> MeshInstance3D:
	builder.index()
	builder.generate_normals()
	return Shape.mesh(parent, builder.commit(), material, at)
