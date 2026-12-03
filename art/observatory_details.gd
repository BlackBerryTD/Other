extends Node3D

const Shape := preload("res://art/geometry.gd")
var _bronze := Shape.material(Color("#8e7358"), 0.49, 0.58)
var _patina := Shape.material(Color("#659795"), 0.48, 0.40)
var _stone := Shape.stone(Color("#474552"), Vector2(0.79, 0.38), 0.32, 0.25)
var _glass := Shape.material(Color("#80b8ba"), 0.3, 0.16)


func _ready() -> void:
	_glass.emission_enabled = true
	_glass.emission = Color("#58969e")
	_glass.emission_energy_multiplier = 0.27
	var axis := Vector3(3.3, 0.026, 0)
	Shape.ring(self, axis, 2.26, 0.055, _bronze)
	Shape.ring(self, axis, 1.94, 0.027, _patina)
	for index in range(24):
		var angle := float(index) * TAU / 24.0
		var north := Vector3(cos(angle), 0, sin(angle))
		Shape.box(self, axis + north * 2.18, Vector3(0.26 if index % 6 == 0 else 0.11, 0.018, 0.036), _bronze).rotation.y = -angle
	for axis_ring: Vector3 in [Vector3(0.75, 0.35, 0), Vector3(1.34, -0.30, 0.96)]:
		Shape.ring(self, axis + Vector3.UP * 2.09, 1.04, 0.071, _bronze, axis_ring)
	for index in range(8):
		var angle := float(index) * TAU / 8.0
		var outward := Vector3(cos(angle), 0, sin(angle))
		Shape.sphere(self, axis + Vector3.UP * 1.53 + outward * 0.84, Vector3(0.13, 0.13, 0.13), _patina)
	for z: float in [-3.7, 3.7]:
		var foot := Vector3(6.6, 0, z)
		Shape.box(self, foot + Vector3.UP * 0.18, Vector3(0.78, 0.36, 0.78), _stone)
		Shape.cylinder(self, foot + Vector3.UP * 1.05, 0.32, 0.2, 0.24, _bronze, 8)
		Shape.cylinder(self, foot + Vector3.UP * 1.30, 0.05, 0.16, 0.30, _glass, 6)
	var mural := Vector3(9.16, 1.32, -4.08)
	Shape.ring(self, mural, 0.78, 0.044, _bronze, Vector3(0, 0, PI / 2.0))
	for star: Vector2 in [Vector2(-0.55, 0.04), Vector2(-0.25, 0.38), Vector2(0.1, 0.27), Vector2(0.38, -0.29), Vector2(0.54, 0.10)]:
		Shape.sphere(self, mural + Vector3(-0.07, star.y, star.x), Vector3(0.075, 0.075, 0.075), _glass)
