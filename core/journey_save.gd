extends RefCounted

const Profile := preload("res://core/character_profile.gd")
const PATH := "user://journey.json"
const TEMP_PATH := "user://journey.json.tmp"
const VERSION := 1


static func write(snapshot: Dictionary) -> Error:
	var file := FileAccess.open(TEMP_PATH, FileAccess.WRITE)
	if file == null:
		return FileAccess.get_open_error()
	file.store_string(JSON.stringify(snapshot))
	file.flush()
	var result := file.get_error()
	file.close()
	if result != OK:
		return result
	return DirAccess.rename_absolute(TEMP_PATH, PATH)


static func read(routes: Array) -> Dictionary:
	if not FileAccess.file_exists(PATH):
		return {}
	var file := FileAccess.open(PATH, FileAccess.READ)
	if file == null or file.get_length() > 65536:
		return {}
	var parsed: Variant = JSON.parse_string(file.get_as_text())
	if not parsed is Dictionary:
		return {}
	var data: Dictionary = parsed
	if data.get("version") != VERSION:
		return {}
	for key: String in ["race", "role", "zone"]:
		if not data.get(key) is String:
			return {}
	if StringName(data.race) not in Profile.RACES or StringName(data.role) not in Profile.CLASSES:
		return {}
	if StringName(data.zone) not in routes:
		return {}
	var position: Variant = data.get("position")
	if not position is Array or position.size() != 3:
		return {}
	for coordinate: Variant in position:
		if not _valid_number(coordinate, -10000.0, 10000.0):
			return {}
	if not _valid_number(data.get("zoom"), 1.0, 30.0):
		return {}
	for key: String in ["herbs", "tonics", "archive_seals"]:
		if not _valid_number(data.get(key), 0.0, 3.0 if key == "archive_seals" else 999.0):
			return {}
		if data[key] != floorf(data[key]):
			return {}
	for key: String in ["intro_seen", "archive_open", "guardian_defeated"]:
		if not data.get(key) is bool:
			return {}
	for key: String in ["shade_won", "tonic_brewed"]:
		if data.has(key) and not data[key] is bool:
			return {}
	if data.archive_open != (data.archive_seals == 3):
		return {}
	for key: String in ["collected", "landmarks"]:
		var names: Variant = data.get(key)
		if not names is Array or names.size() > 128:
			return {}
		for item: Variant in names:
			if not item is String or item.length() > 128:
				return {}
	return data


static func _valid_number(value: Variant, lower: float, upper: float) -> bool:
	return (value is float or value is int) and is_finite(float(value)) and value >= lower and value <= upper
