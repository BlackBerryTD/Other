extends RefCounted

const RACES: Array[StringName] = [&"Human", &"Elf", &"Dwarf", &"Half_Orc", &"Veilborn"]
const CLASSES: Array[StringName] = [&"Fighter", &"Rogue", &"Wizard", &"Cleric", &"Ranger"]

const STARTING_STATS := {
	&"Fighter": {"hp": 24, "armor": 14, "ability": 16, "dexterity": 12, "die": 8},
	&"Rogue": {"hp": 18, "armor": 13, "ability": 16, "dexterity": 16, "die": 6},
	&"Wizard": {"range": 5, "attack": &"HM_ATTACK_ARCANE_BOLT", "hp": 16, "armor": 11, "ability": 16, "dexterity": 12, "die": 8},
	&"Cleric": {"hp": 22, "armor": 14, "ability": 14, "dexterity": 10, "die": 6},
	&"Ranger": {"range": 6, "attack": &"HM_ATTACK_BOW", "hp": 20, "armor": 13, "ability": 16, "dexterity": 14, "die": 8},
}

var race: StringName
var role: StringName


func _init(ancestry: StringName, profession: StringName) -> void:
	assert(ancestry in RACES and profession in CLASSES)
	race = ancestry
	role = profession


func combat_stats() -> Dictionary:
	return STARTING_STATS[role]
