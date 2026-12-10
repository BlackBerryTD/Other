extends Node3D

const Zone := preload("res://scenes/world/world_zone.gd")
const CharacterProfile := preload("res://core/character_profile.gd")
const DepartureIntro := preload("res://scenes/world/departure_intro.gd")
const ObservatoryProgress := preload("res://scenes/world/observatory/observatory_progress.gd")
const JourneySave := preload("res://core/journey_save.gd")
const FieldSupplies := preload("res://scenes/world/field_supplies.gd")
const Ashhaven := preload("res://scenes/world/ashhaven_courtyard.tscn")
const ROUTES := {
	&"ashhaven": "res://scenes/world/ashhaven_courtyard.tscn",
	&"basin": "res://scenes/world/dusk_basin.tscn",
	&"observatory": "res://scenes/world/silent_observatory.tscn",
	&"observatory_fork": "res://scenes/world/observatory/observatory_fork.tscn",
	&"observatory_archive": "res://scenes/world/observatory/observatory_archive.tscn",
	&"observatory_guard": "res://scenes/world/observatory/observatory_guard.tscn",
	&"observatory_sanctum": "res://scenes/world/observatory/observatory_sanctum.tscn",
}
const TITLES := {
	&"ashhaven": &"HM_COURTYARD",
	&"basin": &"HM_BASIN",
	&"observatory": &"HM_OBSERVATORY",
	&"observatory_fork": &"HM_OBSERVATORY_FORK",
	&"observatory_archive": &"HM_OBSERVATORY_ARCHIVE",
	&"observatory_guard": &"HM_OBSERVATORY_GUARD",
	&"observatory_sanctum": &"HM_OBSERVATORY_SANCTUM",
}

@onready var _areas: Node3D = $Areas
@onready var _veil: ColorRect = $Transition/Veil
@onready var _caption: Label = $Transition/Veil/Caption
@onready var _intro: DepartureIntro = $Transition/DepartureIntro

var current_zone: StringName = &"ashhaven"
var zone: Zone
var transitioning := false
var departure_intro_seen := false
var observatory_progress := ObservatoryProgress.new()
var discovered_landmarks: Dictionary[StringName, bool] = {}
var character_profile: CharacterProfile
var field_supplies := FieldSupplies.new()
var checkpoint: Dictionary = {}


func _ready() -> void:
	if checkpoint.is_empty():
		_attach(Ashhaven, &"", 21.0)
	else:
		_resume_checkpoint()


func _resume_checkpoint() -> void:
	transitioning = true
	departure_intro_seen = checkpoint.intro_seen
	observatory_progress.archive_open = checkpoint.archive_open
	observatory_progress.archive_seals = int(checkpoint.archive_seals)
	observatory_progress.guardian_defeated = checkpoint.guardian_defeated
	field_supplies.herbs = int(checkpoint.herbs)
	field_supplies.tonics = int(checkpoint.tonics)
	for key: String in checkpoint.collected:
		field_supplies.collected[StringName(key)] = true
	for key: String in checkpoint.landmarks:
		discovered_landmarks[StringName(key)] = true
	current_zone = StringName(checkpoint.zone)
	_caption.text = tr("HM_LOADING_ZONE") % tr(TITLES[current_zone])
	_veil.show()
	_attach(load(ROUTES[current_zone]) as PackedScene, &"", float(checkpoint.zoom))
	zone.lock_travel(true)
	for frame in range(90):
		if zone._navigation_ready():
			break
		await get_tree().physics_frame
	var point: Array = checkpoint.position
	var restored := zone.restore_position(Vector3(point[0], point[1], point[2]))
	_veil.hide()
	zone.lock_travel(false)
	zone.action_bar.show_notice(tr(&"HM_SAVE_LOADED" if restored else &"HM_SAVE_FALLBACK"), 3.0)
	transitioning = false


func _save_checkpoint() -> void:
	var point := zone.wanderer.global_position
	if transitioning or not zone._can_travel() or not zone.checkpoint_position_is_safe(point):
		zone.action_bar.show_notice(tr(&"HM_SAVE_UNAVAILABLE"), 3.0)
		return
	var profile := character_profile
	if profile == null:
		profile = CharacterProfile.new(&"Human", &"Fighter")
	var result := JourneySave.write({
		"version": JourneySave.VERSION,
		"race": String(profile.race),
		"role": String(profile.role),
		"zone": String(current_zone),
		"position": [point.x, point.y, point.z],
		"zoom": zone.camera.size,
		"intro_seen": departure_intro_seen,
		"archive_open": observatory_progress.archive_open,
		"archive_seals": observatory_progress.archive_seals,
		"guardian_defeated": observatory_progress.guardian_defeated,
		"herbs": field_supplies.herbs,
		"tonics": field_supplies.tonics,
		"collected": field_supplies.collected.keys(),
		"landmarks": discovered_landmarks.keys(),
	})
	zone.action_bar.show_notice(tr(&"HM_SAVE_DONE" if result == OK else &"HM_SAVE_FAILED"), 3.0)


func _attach(scene: PackedScene, arrival: StringName, zoom: float) -> void:
	zone = scene.instantiate() as Zone
	zone.discovered_landmarks = discovered_landmarks
	zone.observatory_progress = observatory_progress
	zone.field_supplies = field_supplies
	zone.configure_character(character_profile)
	zone.set_entry(arrival)
	zone.get_node("IsometricCamera").size = zoom
	zone.travel_requested.connect(_transition_to, CONNECT_DEFERRED)
	zone.checkpoint_requested.connect(_save_checkpoint)
	_areas.add_child(zone)


func _transition_to(next: StringName, arrival: StringName) -> void:
	if transitioning or next == current_zone or not ROUTES.has(next):
		return

	transitioning = true
	zone.lock_travel(true)
	var path: String = ROUTES[next]
	var load_error := ResourceLoader.load_threaded_request(path, "PackedScene")
	_caption.text = tr("HM_LOADING_ZONE") % tr(TITLES[next])
	_veil.modulate.a = 0.0
	_veil.show()
	await create_tween().tween_property(_veil, "modulate:a", 1.0, 0.18).finished
	var first_departure := current_zone == &"ashhaven" and next == &"basin" and not departure_intro_seen
	if first_departure and load_error == OK:
		_caption.hide()
		_intro.play()
		await _intro.dismissed
		_caption.show()

	if load_error == OK:
		while ResourceLoader.load_threaded_get_status(path) == ResourceLoader.THREAD_LOAD_IN_PROGRESS:
			await get_tree().process_frame
		if ResourceLoader.load_threaded_get_status(path) == ResourceLoader.THREAD_LOAD_LOADED:
			var scene := ResourceLoader.load_threaded_get(path) as PackedScene
			var zoom := zone.camera.size
			_areas.remove_child(zone)
			zone.queue_free()
			current_zone = next
			if first_departure:
				departure_intro_seen = true
			_attach(scene, arrival, zoom)
			zone.lock_travel(true)
			for frame in range(90):
				if zone._navigation_ready():
					break
				await get_tree().physics_frame
		else:
			load_error = ERR_CANT_OPEN

	if load_error != OK:
		_caption.text = tr("HM_TRAVEL_FAILED")
		await get_tree().create_timer(1.0).timeout

	await create_tween().tween_property(_veil, "modulate:a", 0.0, 0.23).finished
	_veil.hide()
	zone.lock_travel(false)
	transitioning = false
