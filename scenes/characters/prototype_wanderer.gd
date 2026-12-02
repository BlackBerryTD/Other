extends CharacterBody3D

signal arrived

@export var speed := 4.5
@onready var agent: NavigationAgent3D = $NavigationAgent3D
@onready var visuals: Node3D = $Visuals

var _moving := false

func move_to(point: Vector3) -> void:
	agent.target_position = point
	_moving = true

func stop() -> void:
	_moving = false

func _physics_process(delta: float) -> void:
	velocity.x = 0.0
	velocity.z = 0.0
	if _moving:
		var next_point := agent.get_next_path_position()
		if agent.is_navigation_finished():
			stop()
			arrived.emit()
		else:
			var offset := next_point - global_position
			offset.y = 0.0
			var step := offset.limit_length(speed * delta) / delta
			velocity.x = step.x
			velocity.z = step.z
			if step.length_squared() > 0.01:
				var yaw := atan2(-step.x, -step.z)
				visuals.rotation.y = lerp_angle(visuals.rotation.y, yaw, minf(delta * 14.0, 1.0))
	velocity.y = -0.5 if is_on_floor() else velocity.y - 20.0 * delta
	move_and_slide()

