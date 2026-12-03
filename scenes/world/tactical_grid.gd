extends Node3D

const CELL_SIZE := 1.5
const COLUMNS := 16
const ROWS := 12
const ORIGIN := Vector3(-12.0, 0.025, -9.0)

var _lines: MeshInstance3D
var _cells := MeshInstance3D.new()
var _cell_mesh := ImmediateMesh.new()
var _cell_material := StandardMaterial3D.new()


static func cell_center(cell: Vector2i) -> Vector3:
	return ORIGIN + Vector3((cell.x + 0.5) * CELL_SIZE, 0.0, (cell.y + 0.5) * CELL_SIZE)


static func world_to_cell(point: Vector3) -> Vector2i:
	return Vector2i(floori((point.x - ORIGIN.x) / CELL_SIZE), floori((point.z - ORIGIN.z) / CELL_SIZE))


func _ready() -> void:
	var material := StandardMaterial3D.new()
	material.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	material.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	material.albedo_color = Color(0.66, 0.78, 0.77, 0.45)

	var lines := ImmediateMesh.new()
	lines.surface_begin(Mesh.PRIMITIVE_LINES, material)
	for column in range(COLUMNS + 1):
		var x := column * CELL_SIZE
		lines.surface_add_vertex(ORIGIN + Vector3(x, 0.0, 0.0))
		lines.surface_add_vertex(ORIGIN + Vector3(x, 0.0, ROWS * CELL_SIZE))
	for row in range(ROWS + 1):
		var z := row * CELL_SIZE
		lines.surface_add_vertex(ORIGIN + Vector3(0.0, 0.0, z))
		lines.surface_add_vertex(ORIGIN + Vector3(COLUMNS * CELL_SIZE, 0.0, z))
	lines.surface_end()
	_lines = MeshInstance3D.new()
	_lines.mesh = lines
	_lines.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	_lines.hide()
	add_child(_lines)

	_cell_material.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	_cell_material.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	_cell_material.cull_mode = BaseMaterial3D.CULL_DISABLED
	_cell_material.vertex_color_use_as_albedo = true
	_cells.mesh = _cell_mesh
	_cells.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	add_child(_cells)


func toggle_lines() -> void:
	_lines.visible = not _lines.visible


func clear_combat() -> void:
	_cell_mesh.clear_surfaces()


func show_combat(reachable: Array, hero: Vector2i, enemy: Vector2i, in_range: bool) -> void:
	clear_combat()
	_cell_mesh.surface_begin(Mesh.PRIMITIVE_TRIANGLES, _cell_material)
	for cell: Vector2i in reachable:
		_add_tile(cell, Color(0.42, 0.69, 0.40, 0.59))
	_add_tile(hero, Color(0.50, 0.76, 0.47, 0.85))
	var target_color := Color(0.96, 0.32, 0.14, 0.66) if in_range else Color(0.83, 0.30, 0.25, 0.68)
	_add_tile(enemy, target_color)
	_cell_mesh.surface_end()


func _add_tile(cell: Vector2i, color: Color) -> void:
	var center := cell_center(cell) + Vector3.UP * 0.015
	var half := CELL_SIZE * 0.46
	var inside := half - 0.032
	_add_quad(center, -inside, -inside, inside, inside, Color(color, color.a * 0.24))
	_add_quad(center, -half, -half, half, -inside, color)
	_add_quad(center, -half, inside, half, half, color)
	_add_quad(center, -half, -inside, -inside, inside, color)
	_add_quad(center, inside, -inside, half, inside, color)


func _add_quad(center: Vector3, west: float, north: float, east: float, south: float, color: Color) -> void:
	var nw := center + Vector3(west, 0, north)
	var ne := center + Vector3(east, 0, north)
	var sw := center + Vector3(west, 0, south)
	var se := center + Vector3(east, 0, south)
	for vertex: Vector3 in [nw, ne, sw, ne, se, sw]:
		_cell_mesh.surface_set_color(color)
		_cell_mesh.surface_add_vertex(vertex)
