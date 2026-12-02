extends Camera3D

const VIEW_OFFSET := Vector3(14.0, 14.0, 14.0)

@export var follow_target: Node3D
var _focus: Vector3

func _ready() -> void:
	_focus = follow_target.global_position
	_update_view()

func _process(delta: float) -> void:
	_focus = _focus.lerp(follow_target.global_position, 1.0 - exp(-7.0 * delta))
	_update_view()

func zoom_by(amount: float) -> void:
	size = clampf(size + amount, 13.0, 30.0)

func _update_view() -> void:
	global_position = _focus + VIEW_OFFSET
	look_at(_focus)

