extends RefCounted


static func surface() -> SurfaceTool:
	var mesh := SurfaceTool.new()
	mesh.begin(Mesh.PRIMITIVE_TRIANGLES)
	mesh.set_smooth_group(-1)
	return mesh


static func block(mesh: SurfaceTool, center: Vector3, size: Vector3, bevel: float, basis: Basis, rng: RandomNumberGenerator) -> void:
	var half := size * 0.5
	var cut := minf(bevel, minf(half.x, minf(half.y, half.z)) * 0.8)
	var rings: Array[Vector3] = []
	for row in range(4):
		var inside := cut * 0.58 if row == 0 or row == 3 else 0.0
		var y: float = [-half.y, -half.y + cut, half.y - cut, half.y][row]
		var x := half.x - inside
		var z := half.z - inside
		for rim: Vector2 in [
			Vector2(x, cut - z), Vector2(x, z - cut), Vector2(x - cut, z), Vector2(cut - x, z),
			Vector2(-x, z - cut), Vector2(-x, cut - z), Vector2(cut - x, -z), Vector2(x - cut, -z),
		]:
			var chip := Vector3(rng.randf_range(-cut, cut), rng.randf_range(-cut, cut), rng.randf_range(-cut, cut)) * 0.24
			rings.append(center + basis * (Vector3(rim.x, y, rim.y) + chip))
	for side in range(8):
		var next := (side + 1) % 8
		for row in range(3):
			var index := row * 8
			quad(mesh, rings[index + side], rings[index + next], rings[index + side + 8], rings[index + next + 8])
		if side > 0 and side < 7:
			triangle(mesh, rings[0], rings[side + 1], rings[side])
			triangle(mesh, rings[24], rings[24 + side], rings[25 + side])


static func quad(mesh: SurfaceTool, a: Vector3, b: Vector3, c: Vector3, d: Vector3) -> void:
	triangle(mesh, a, b, c)
	triangle(mesh, b, d, c)


static func triangle(mesh: SurfaceTool, a: Vector3, b: Vector3, c: Vector3) -> void:
	mesh.add_vertex(a)
	mesh.add_vertex(b)
	mesh.add_vertex(c)
