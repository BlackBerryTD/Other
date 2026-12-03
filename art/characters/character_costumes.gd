extends RefCounted

const Form := preload("res://art/characters/character_forms.gd")
const Shape := preload("res://art/geometry.gd")


static func hood(parent: Node3D, fabric: Material, trim: Material, elongated: bool) -> void:
	var builder := Form.surface()
	var rings: Array[Vector3] = []
	for row in range(13):
		var angle := -1.02 + row * 0.188
		var fullness := cos(angle)
		for edge in range(30):
			var ratio := float(edge) / 29.0
			var azimuth := lerpf(-2.20, 2.20, ratio)
			var pleat := sin(ratio * 38.0) * (0.008 + 0.009 * fullness)
			var width := fullness * (0.195 + pleat)
			var y := 0.03 + sin(angle) * (0.251 if elongated else 0.224)
			rings.append(Vector3(sin(azimuth) * width, y, 0.011 + cos(azimuth) * (fullness * 0.218 + pleat)))
	for row in range(12):
		for edge in range(29):
			var index := row * 30 + edge
			Form.quad(builder, rings[index], rings[index + 1], rings[index + 30], rings[index + 31])
	Form.attach(parent, builder, fabric)
	for side: int in [0, 29]:
		for row in range(12):
			var point := rings[row * 30 + side]
			var next := rings[(row + 1) * 30 + side]
			Shape.rod(parent, point, next, 0.006, trim)


static func cloak(parent: Node3D, fabric: Material, trim: Material, shade: bool) -> MeshInstance3D:
	var builder := Form.surface()
	var points: Array[Vector3] = []
	for row in range(12):
		var fall := float(row) / 11.0
		for strip in range(31):
			var u := float(strip) / 30.0
			var sweep := lerpf(-2.03, 1.94, u)
			var fold := (sin(u * 39 + fall * 2.4) * 0.027 + sin(u * 82) * 0.009) * (0.31 + fall * 0.69)
			var length := (1.22 if shade else 0.91) + 0.086 * sin(u * 7.3) + fold
			var tears := (0.185 if shade else 0.043) * pow(fall, 7) * maxf(0.0, sin(u * 141))
			var width := lerpf(0.30, 0.42 if shade else 0.47, fall) + fold
			var x := sin(sweep) * width + fall * fall * (0.127 if shade else -0.07)
			var z := cos(sweep) * (0.228 + fall * 0.23 + fold) + fall * 0.072 + 0.026 * sin(fall * 13 + u * 7)
			points.append(Vector3(x, -fall * length + tears, z))
	for row in range(11):
		for strip in range(30):
			var start := row * 31 + strip
			if shade and (row > 8 and strip in [6, 19] or row > 9 and strip in [11, 25]):
				continue
			Form.quad(builder, points[start], points[start + 1], points[start + 31], points[start + 32])
	var mesh := Form.attach(parent, builder, fabric)
	if not shade:
		var edge := Form.surface()
		for index in range(30):
			var a := points[11 * 31 + index]
			var b := points[11 * 31 + index + 1]
			var up := Vector3(0, 0.022, 0.005)
			Form.quad(edge, a, b, a + up, b + up)
		Form.attach(mesh, edge, trim)
	return mesh


static func blade(parent: Node3D, at: Vector3, metal: Material, grip: Material, brass: Material) -> Node3D:
	var weapon := Form.pivot(parent, at)
	var outline := PackedVector2Array([Vector2(-0.035, 0.02), Vector2(0.035, 0.02), Vector2(0.032, 0.53), Vector2(0, 0.67), Vector2(-0.025, 0.48)])
	Form.plate(weapon, Vector3.ZERO, outline, 0.025, metal)
	Form.plate(weapon, Vector3(0, 0, 0.004), outline, 0.020, metal).rotate_y(PI)
	Shape.rod(weapon, Vector3(-0.092, -0.016, 0), Vector3(0.091, 0.017, 0), 0.020, brass)
	Shape.cylinder(weapon, Vector3(0, -0.075, 0), 0.024, 0.027, 0.121, grip, 8)
	Shape.sphere(weapon, Vector3(0, -0.145, 0), Vector3(0.069, 0.052, 0.056), brass)
	return weapon


static func padded_pack(parent: Node3D, leather: Material, cloth: Material, brass: Material) -> void:
	var pack := Form.pivot(parent, Vector3(0.10, 1.16, 0.367))
	pack.rotation.z = 0.14
	Form.loft(pack, Vector3.ZERO, [
		Vector4(-0.22, 0.105, 0.056, 0.09), Vector4(-0.15, 0.158, 0.096, 0.077),
		Vector4(0.11, 0.165, 0.091, 0.071), Vector4(0.18, 0.132, 0.053, 0.051)
	], leather, 10)
	Form.plate(pack, Vector3(0, 0.047, 0.165), PackedVector2Array([
		Vector2(-0.14, 0.095), Vector2(0.13, 0.09), Vector2(0.122, -0.028), Vector2(0.03, -0.072), Vector2(-0.13, -0.042)
	]), 0.021, cloth).rotate_y(PI)
	for side: float in [-1, 1]:
		Shape.rod(pack, Vector3(side * 0.086, 0.15, 0.158), Vector3(side * 0.071, -0.135, 0.176), 0.012, cloth)
		Shape.ring(pack, Vector3(side * 0.071, -0.038, 0.181), 0.027, 0.008, brass, Vector3(PI / 2.0, 0, 0))
	var roll := Shape.cylinder(pack, Vector3(0, 0.207, 0.106), 0.082, 0.072, 0.355, cloth, 12)
	roll.rotation.z = PI / 2.0
	for x: float in [-0.105, 0.106]:
		Shape.ring(pack, Vector3(x, 0.208, 0.106), 0.080, 0.013, leather, Vector3(0, 0, PI / 2.0))


static func studs(parent: Node3D, locations: Array[Vector3], material: Material, width := 0.025) -> void:
	for point in locations:
		Shape.sphere(parent, point, Vector3(width, width, width * 0.57), material)
