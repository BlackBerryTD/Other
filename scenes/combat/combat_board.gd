extends RefCounted

const Grid := preload("res://scenes/world/tactical_grid.gd")
const DIRECTIONS := [Vector2i.RIGHT, Vector2i.DOWN, Vector2i.LEFT, Vector2i.UP]
const INVALID := Vector2i(-1, -1)

var _links: Dictionary = {}


func build(space: PhysicsDirectSpaceState3D, map: RID) -> void:
	_links.clear()
	for y in range(Grid.ROWS):
		for x in range(Grid.COLUMNS):
			var cell := Vector2i(x, y)
			var center := Grid.cell_center(cell)
			if NavigationServer3D.map_get_closest_point(map, center).distance_to(center) <= 0.22:
				_links[cell] = []

	for cell: Vector2i in _links:
		for direction: Vector2i in [Vector2i.RIGHT, Vector2i.DOWN]:
			var neighbor := cell + direction
			if _links.has(neighbor) and _edge_clear(space, cell, neighbor):
				_links[cell].append(neighbor)
				_links[neighbor].append(cell)


func _edge_clear(space: PhysicsDirectSpaceState3D, origin: Vector2i, destination: Vector2i) -> bool:
	var start := Grid.cell_center(origin)
	var finish := Grid.cell_center(destination)
	var across := (finish - start).normalized().cross(Vector3.UP)
	# Sweep the center and both sides of the actor's footprint against courtyard obstacles.
	for lane: float in [-0.32, 0.0, 0.32]:
		var offset := across * lane + Vector3.UP * 0.30
		var ray := PhysicsRayQueryParameters3D.create(start + offset, finish + offset, 3)
		ray.hit_from_inside = true
		if not space.intersect_ray(ray).is_empty():
			return false
	return true


func closest_cell(point: Vector3) -> Vector2i:
	var nearest := INVALID
	var distance := 1.65 * 1.65
	for cell: Vector2i in _links:
		var candidate := Grid.cell_center(cell).distance_squared_to(point)
		if candidate < distance:
			distance = candidate
			nearest = cell
	return nearest


func adjacent(origin: Vector2i, destination: Vector2i) -> bool:
	return _links.has(origin) and _links[origin].has(destination)


func has_line_of_fire(start: Vector2i, end: Vector2i) -> bool:
	var span := (end - start).abs()
	var direction := (end - start).sign()
	var horizontal := Vector2i(direction.x, 0)
	var vertical := Vector2i(0, direction.y)
	var cell := start
	var crossed := Vector2i.ZERO
	while cell != end:
		var x := (2 * crossed.x + 1) * span.y
		var y := (2 * crossed.y + 1) * span.x
		if x == y:
			var corner := cell + horizontal + vertical
			if not (adjacent(cell, cell + horizontal) and adjacent(cell, cell + vertical)
					and adjacent(cell + horizontal, corner) and adjacent(cell + vertical, corner)):
				return false
			cell = corner
			crossed += Vector2i.ONE
		elif x < y:
			if not adjacent(cell, cell + horizontal):
				return false
			cell += horizontal
			crossed.x += 1
		else:
			if not adjacent(cell, cell + vertical):
				return false
			cell += vertical
			crossed.y += 1
	return start != end


func reachable(origin: Vector2i, occupied: Vector2i, limit: int) -> Dictionary:
	var paths: Dictionary = {origin: []}
	var queue: Array[Vector2i] = [origin]
	var index := 0
	while index < queue.size():
		var cell := queue[index]
		index += 1
		var path: Array = paths[cell]
		if path.size() >= limit:
			continue
		for neighbor: Vector2i in _links.get(cell, []):
			if neighbor == occupied or paths.has(neighbor):
				continue
			paths[neighbor] = path + [neighbor]
			queue.append(neighbor)
	return paths


func approach(origin: Vector2i, target: Vector2i) -> Array:
	var paths := reachable(origin, target, _links.size())
	var shortest: Array = []
	for direction: Vector2i in DIRECTIONS:
		var cell := target + direction
		if adjacent(cell, target) and paths.has(cell):
			var path: Array = paths[cell]
			if path.is_empty():
				return []
			if shortest.is_empty() or path.size() < shortest.size():
				shortest = path
	return shortest

