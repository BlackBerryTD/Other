extends RefCounted

const NOTES := {
	&"HM_BASIN_STONE": &"HM_BASIN_STONE_NOTE",
	&"HM_BASIN_RUINS": &"HM_BASIN_RUINS_NOTE",
	&"HM_OBSERVATORY": &"HM_OBSERVATORY_APPROACH_NOTE",
	&"HM_OBSERVATORY_ARMILLARY": &"HM_OBSERVATORY_ARMILLARY_NOTE",
	&"HM_OBSERVATORY_LENS": &"HM_OBSERVATORY_LENS_NOTE",
}


static func quests(departed: bool, found: Dictionary, archive_open: bool, guardian_won: bool,
		shade_won: bool, brewed: bool, in_archive: bool) -> Array:
	var arrived := found.has(&"HM_OBSERVATORY_ARMILLARY")
	var finished := found.has(&"HM_OBSERVATORY_LENS")
	var objective := &"HM_QUEST_ROAD_START"
	if finished:
		objective = &"HM_QUEST_ROAD_DONE"
	elif guardian_won:
		objective = &"HM_QUEST_ROAD_LENS"
	elif arrived:
		objective = &"HM_QUEST_ROAD_GUARD"
	elif departed:
		objective = &"HM_QUEST_ROAD_BASIN"
	var entries := [
		[&"HM_QUEST_ROAD", objective, finished],
		[&"HM_QUEST_SHADE", &"HM_QUEST_SHADE_DONE" if shade_won else &"HM_QUEST_SHADE_FIND", shade_won],
	]
	if departed or brewed:
		entries.append([&"HM_QUEST_TONIC", &"HM_QUEST_TONIC_DONE" if brewed else &"HM_QUEST_TONIC_FIND", brewed])
	if arrived or in_archive or archive_open:
		var archive_goal := &"HM_QUEST_ARCHIVE_FIND"
		if archive_open:
			archive_goal = &"HM_QUEST_ARCHIVE_DONE"
		elif in_archive:
			archive_goal = &"HM_ARCHIVE_CLUE"
		entries.append([&"HM_QUEST_ARCHIVE", archive_goal, archive_open])
	return entries


static func notes(found: Dictionary) -> Dictionary:
	var entries := {}
	for key: StringName in NOTES:
		if found.has(key):
			entries[key] = NOTES[key]
	return entries
