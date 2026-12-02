extends Node3D

const Zone := preload("res://scenes/world/world_zone.gd")
const Ashhaven := preload("res://scenes/world/ashhaven_courtyard.tscn")
const ROUTES := {&"ashhaven": "res://scenes/world/ashhaven_courtyard.tscn", &"basin": "res://scenes/world/dusk_basin.tscn"}
const TITLES := {&"ashhaven": &"HM_COURTYARD", &"basin": &"HM_BASIN"}

@onready var _areas: Node3D = $Areas
@onready var _veil: ColorRect = $Transition/Veil
@onready var _caption: Label = $Transition/Veil/Caption

var current_zone: StringName = &"ashhaven"
var zone: Zone
var transitioning := false


func _ready() -> void:
	_attach(Ashhaven, &"", 21.0)


func _attach(scene: PackedScene, arrival: StringName, zoom: float) -> void:
	zone = scene.instantiate() as Zone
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

	if load_error == OK:
		while ResourceLoader.load_threaded_get_status(path) == ResourceLoader.THREAD_LOAD_IN_PROGRESS:
			await get_tree().process_frame
		if ResourceLoader.load_threaded_get_status(path) == ResourceLoader.THREAD_LOAD_LOADED:
			var scene := ResourceLoader.load_threaded_get(path) as PackedScene
			var zoom := zone.camera.size
			_areas.remove_child(zone)
			zone.queue_free()
			current_zone = next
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
