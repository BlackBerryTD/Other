extends CharacterBody3D

signal arrived
signal manual_walk_started

@export var speed := 4.5
@onready var agent: NavigationAgent3D = $NavigationAgent3D
@onready var visuals: Node3D = $Visuals

var _moving := false
var _manual := false
var manual_walk_enabled := true

func move_to(point: Vector3) -> void:
	agent.target_position = point
	_moving = true

func stop() -> void:
	_moving = false

func _physics_process(delta: float) -> void:
	var direction := Input.get_vector(&"walk_left", &"walk_right", &"walk_forward", &"walk_back")
	var manual := manual_walk_enabled and not direction.is_zero_approx()
	if manual and not _manual:
		stop()
		manual_walk_started.emit()
	_manual = manual
	var step := Vector3.ZERO
	if manual:
		step = _manual_velocity(direction, delta)
	elif _moving:
		var next_point := agent.get_next_path_position()
		if agent.is_navigation_finished():
			stop()
			arrived.emit()
		else:
			var offset := next_point - global_position
			offset.y = 0.0
			step = offset.limit_length(speed * delta) / delta
	velocity.x = step.x
	velocity.z = step.z
	if step.length_squared() > 0.01:
		var yaw := atan2(-step.x, -step.z)
		visuals.rotation.y = lerp_angle(visuals.rotation.y, yaw, minf(delta * 14.0, 1.0))
	velocity.y = -0.5 if is_on_floor() else velocity.y - 20.0 * delta
	move_and_slide()


func _manual_velocity(direction: Vector2, delta: float) -> Vector3:
	var camera := get_viewport().get_camera_3d()
	if camera == null:
		return Vector3.ZERO
	var right := camera.global_basis.x
	var back := camera.global_basis.z
	right.y = 0.0
	back.y = 0.0
	var motion := (right.normalized() * direction.x + back.normalized() * direction.y) * speed
	var ahead := global_position + motion * delta + motion.normalized() * 0.29
	var ray := PhysicsRayQueryParameters3D.create(ahead + Vector3.UP * 0.46, ahead - Vector3.UP * 0.53, 1)
	var hit := get_world_3d().direct_space_state.intersect_ray(ray)
	if hit.is_empty() or not hit.collider.is_in_group(&"prototype_ground") or hit.normal.y < cos(floor_max_angle):
		return Vector3.ZERO
	return motion
