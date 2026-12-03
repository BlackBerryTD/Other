extends Node3D

const Zone := preload("res://scenes/world/world_zone.gd")
const CharacterProfile := preload("res://core/character_profile.gd")
const DepartureIntro := preload("res://scenes/world/departure_intro.gd")
const ObservatoryProgress := preload("res://scenes/world/observatory/observatory_progress.gd")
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


func _ready() -> void:
	_attach(Ashhaven, &"", 21.0)


func _attach(scene: PackedScene, arrival: StringName, zoom: float) -> void:
	zone = scene.instantiate() as Zone
	zone.discovered_landmarks = discovered_landmarks
	zone.observatory_progress = observatory_progress
	zone.configure_character(character_profile)
	zone.set_entry(arrival)
	zone.get_node("IsometricCamera").size = zoom
	zone.travel_requested.connect(_transition_to, CONNECT_DEFERRED)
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
