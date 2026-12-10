extends Node3D

const Shape := preload("res://art/geometry.gd")
const MAGIC := [Color("#62e5ee"), Color("#ffad50"), Color("#a9ccff"), Color("#b5a4ff")]
const FEATHERS := [Color("#d9c99d"), Color("#bf6f45"), Color("#9fc1be"), Color("#a99ac5")]

var _body := Node3D.new()
var _trail: Array[MeshInstance3D] = []
var _start: Vector3
var _end: Vector3
var _lift: float
var _duration: float
var _arcane: bool


func launch(arcane: bool, style: int, start: Vector3, target_feet: Vector3, hit: bool) -> void:
	_arcane = arcane
	_start = start
	_end = target_feet + Vector3.UP * 1.03
	var direction := (_end - start).normalized()
	if not hit:
		_end += direction.cross(Vector3.UP).normalized() * 0.88
		_end.y = target_feet.y + (0.32 if arcane else 0.045)
	var distance := start.distance_to(_end)
	_lift = minf(distance * 0.045, 0.34) if arcane else clampf(distance * 0.105, 0.13, 0.84)
	_duration = clampf(distance / (13.5 if arcane else 15.0), 0.24, 0.67)
	var tint: Color = MAGIC[style] if arcane else FEATHERS[style]
	add_child(_body)
	if arcane:
		_spell(tint, style)
	else:
		_arrow(tint, style == 1)
	_fly(0.0)
	var flight := create_tween()
	flight.tween_method(_fly, 0.0, 1.0, _duration)
	await flight.finished
	_impact(tint, hit)


func _path(t: float) -> Vector3:
	return _start.lerp(_end, t) + Vector3.UP * (4.0 * _lift * t * (1.0 - t))


func _fly(t: float) -> void:
	var position_on_path := _path(t)
	var tangent := _end - _start + Vector3.UP * (_lift * (4.0 - 8.0 * t))
	_body.look_at_from_position(position_on_path, position_on_path + tangent)
	if _arcane:
		_body.rotate_object_local(Vector3.FORWARD, t * TAU * 1.35)
	for index in _trail.size():
		var delay := (index + 1) * 0.024 / _duration
		_trail[index].visible = t > delay
		_trail[index].global_position = _path(maxf(0.0, t - delay))


func _arrow(tint: Color, heavy: bool) -> void:
	var wood := Shape.material(Color("#a57f51"))
	var metal := Shape.material(Color("#e1e9e9"), 0.42, 0.35)
	var feather := Shape.material(tint)
	feather.cull_mode = BaseMaterial3D.CULL_DISABLED
	var radius := 0.032 if heavy else 0.024
	Shape.cylinder(_body, Vector3(0, 0, 0.54), radius, radius, 0.80, wood, 8).rotation.x = PI * 0.5
	var length := 0.23 if heavy else 0.19
	var tip := Shape.cylinder(_body, Vector3(0, 0, length * 0.5), 0.0, 0.075 if heavy else 0.054, length, metal, 4)
	tip.rotation.x = -PI * 0.5
	tip.scale.z = 0.64
	for z: float in [0.20, 0.70, 0.89]:
		Shape.cylinder(_body, Vector3(0, 0, z), radius + 0.008, radius + 0.008, 0.035, metal, 8).rotation.x = PI * 0.5
	var vane := SurfaceTool.new()
	vane.begin(Mesh.PRIMITIVE_TRIANGLES)
	for vertex: Vector3 in [Vector3(0.018,0,0.58), Vector3(0.135,0,0.75), Vector3(0.12,0,0.92),
			Vector3(0.018,0,0.58), Vector3(0.12,0,0.92), Vector3(0.018,0,0.90)]:
		vane.add_vertex(vertex)
	vane.generate_normals()
	var fin := vane.commit()
	for index in 3:
		Shape.mesh(_body, fin, feather, Vector3.ZERO).rotation.z = index * TAU / 3.0
	Shape.box(_body, Vector3(0, 0, 0.95), Vector3(0.063, 0.041, 0.07), feather)


func _spell(tint: Color, style: int) -> void:
	var scale_factor := 1.24 if style == 1 else 1.0
	var glow := _glow(tint)
	var core := _glow(tint.lerp(Color.WHITE, 0.62))
	var crystal := SphereMesh.new()
	crystal.radius = 1.0
	crystal.height = 2.0
	crystal.radial_segments = 5
	crystal.rings = 2
	Shape.mesh(_body, crystal, core, Vector3.ZERO).scale = Vector3(0.20, 0.22, 0.32 if style == 2 else 0.24) * scale_factor
	Shape.ring(_body, Vector3.ZERO, 0.29 * scale_factor, 0.04, glow, Vector3(0.90, 0.0, 0.55))
	for index in 4:
		var angle := index * TAU / 4.0
		var splinter := Shape.mesh(_body, crystal, glow, Vector3(cos(angle), sin(angle), 0.35) * 0.28 * scale_factor)
		splinter.rotation.z = angle
		splinter.scale = Vector3(0.064, 0.074, 0.19) * scale_factor
	for index in 10:
		var mote := Shape.mesh(self, crystal, glow, Vector3.ZERO)
		mote.scale = Vector3.ONE * 0.065 * (1.0 - index / 11.0) * scale_factor
		mote.hide()
		_trail.append(mote)
	var light := OmniLight3D.new()
	light.light_color = tint
	light.light_energy = 0.76 * scale_factor
	light.omni_range = 1.65 * scale_factor
	_body.add_child(light)


func _impact(tint: Color, hit: bool) -> void:
	for mote in _trail:
		mote.hide()
	if _arcane or hit:
		_body.hide()
	var burst := Node3D.new()
	add_child(burst)
	burst.global_position = _end
	var sparks := _glow(tint.lerp(Color.WHITE, 0.35))
	var effect := create_tween().set_parallel(true)
	var count := 12 if _arcane else (7 if hit else 4)
	for index in count:
		var angle := index * TAU / count
		var direction := Vector3(cos(angle), 0.35 + sin(index * 2.4) * 0.45, sin(angle)).normalized()
		var shard := Shape.cylinder(burst, direction * 0.08, 0.0, 0.044, 0.14, sparks, 4)
		shard.quaternion = Quaternion(Vector3.UP, direction)
		effect.tween_property(shard, "position", direction * (0.98 if _arcane else 0.4), 0.30).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
		effect.tween_property(shard, "scale", Vector3.ZERO, 0.25).set_delay(0.05)
	if _arcane:
		sparks.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
		var ring := Shape.ring(burst, Vector3.ZERO, 0.79, 0.05, sparks, Vector3(0.9 if hit else 0.15, 0, 0.45))
		ring.scale = Vector3.ONE * 0.15
		effect.tween_property(ring, "scale", Vector3.ONE, 0.32)
		effect.tween_property(sparks, "albedo_color:a", 0.0, 0.32)
	elif not hit:
		effect.tween_property(_body, "scale", Vector3.ZERO, 0.15).set_delay(0.60)
	effect.chain().tween_callback(queue_free)


func _glow(tint: Color) -> StandardMaterial3D:
	var material := Shape.material(tint)
	material.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	return material
