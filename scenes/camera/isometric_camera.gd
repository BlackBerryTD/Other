extends Camera3D

const VIEW_OFFSET := Vector3(14.0, 14.0, 14.0)

@export var follow_target: Node3D
@export var ground_bounds := Rect2()
@export var ground_margin := 0.0
var _focus: Vector3


func _ready() -> void:
	reset_focus()


func reset_focus() -> void:
	_focus = follow_target.global_position
	_update_view()


func _process(delta: float) -> void:
	_focus = _focus.lerp(follow_target.global_position, 1.0 - exp(-7.0 * delta))
	_update_view()


func zoom_by(amount: float) -> void:
	size = clampf(size + amount, 13.0, 30.0)


func _update_view() -> void:
	var focus := _focus
	if ground_bounds.has_area():
		var viewport_size := get_viewport().get_visible_rect().size
		var aspect := viewport_size.aspect()
		var projection_factor := (aspect + sqrt(3.0)) / (2.0 * sqrt(2.0))
		var limit := ground_bounds.grow(-ground_margin)
		var max_size := minf(limit.size.x, limit.size.y) * 0.5 / projection_factor
		size = minf(size, max_size)
		limit = limit.grow(-size * projection_factor)
		focus.x = clampf(focus.x, limit.position.x, limit.end.x)
		focus.z = clampf(focus.z, limit.position.y, limit.end.y)
	global_position = focus + VIEW_OFFSET
	look_at(focus)
