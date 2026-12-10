extends RefCounted

const STONE := preload("res://art/weathered_surface.gdshader")
const GROUND := preload("res://art/lichen_ground.gdshader")
const CANOPY := preload("res://art/woodland_canopy.gdshader")


static func material(color: Color, roughness: float = 0.87, metallic: float = 0.0) -> StandardMaterial3D:
	var finish := StandardMaterial3D.new()
	finish.albedo_color = color
	finish.roughness = roughness
	finish.metallic = metallic
	return finish


static func stone(color: Color, courses: Vector2, dampness: float, moss: float, paving: float = 1.0) -> ShaderMaterial:
	var finish := ShaderMaterial.new()
	finish.shader = STONE
	finish.set_shader_parameter(&"tone", color)
	finish.set_shader_parameter(&"courses", courses)
	finish.set_shader_parameter(&"dampness", dampness)
	finish.set_shader_parameter(&"moss", moss)
	finish.set_shader_parameter(&"paving", paving)
	return finish


static func ground(base: Color, fleck: Color, road_mask: Texture2D) -> ShaderMaterial:
	var material := ShaderMaterial.new()
	material.shader = GROUND
	material.set_shader_parameter(&"base", base)
	material.set_shader_parameter(&"fleck", fleck)
	material.set_shader_parameter(&"road_mask", road_mask)
	return material


static func woodland() -> ShaderMaterial:
	var finish := ShaderMaterial.new()
	finish.shader = CANOPY
	return finish


static func mesh(parent: Node3D, model: Mesh, finish: Material, point: Vector3) -> MeshInstance3D:
	var part := MeshInstance3D.new()
	part.mesh = model
	part.material_override = finish
	part.position = point
	parent.add_child(part)
	return part


static func box(parent: Node3D, point: Vector3, size: Vector3, finish: Material) -> MeshInstance3D:
	var model := BoxMesh.new()
	model.size = size
	return mesh(parent, model, finish, point)


static func cylinder(parent: Node3D, point: Vector3, top: float, bottom: float, height: float, finish: Material, sides: int = 12) -> MeshInstance3D:
	var model := CylinderMesh.new()
	model.top_radius = top
	model.bottom_radius = bottom
	model.height = height
	model.radial_segments = sides
	model.rings = 0
	return mesh(parent, model, finish, point)


static func sphere(parent: Node3D, point: Vector3, size: Vector3, finish: Material) -> MeshInstance3D:
	var model := SphereMesh.new()
	model.radius = 0.5
	model.height = 1.0
	model.radial_segments = 20
	model.rings = 12
	var part := mesh(parent, model, finish, point)
	part.scale = size
	return part


static func rod(parent: Node3D, start: Vector3, finish_point: Vector3, radius: float, finish: Material) -> MeshInstance3D:
	var direction := finish_point - start
	var part := cylinder(parent, (start + finish_point) * 0.5, radius, radius, direction.length(), finish, 8)
	part.quaternion = Quaternion(Vector3.UP, direction.normalized())
	return part


static func ring(parent: Node3D, point: Vector3, radius: float, thickness: float, finish: Material, tilt := Vector3.ZERO) -> MeshInstance3D:
	var model := TorusMesh.new()
	model.outer_radius = radius
	model.inner_radius = radius - thickness
	model.rings = 36
	model.ring_segments = 10
	var part := mesh(parent, model, finish, point)
	part.rotation = tilt
	return part
